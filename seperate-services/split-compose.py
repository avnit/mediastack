#!/usr/bin/env python3
"""Split the single-file stack into one compose file per service.

    ./split-compose.py           write <service>/docker-compose.yaml for every
                                 service, and the dependency table inside
                                 master-deploy.sh
    ./split-compose.py --check   write nothing; list what differs from what
                                 this script would write (exit 1 if anything)

Source: ../full-download-vpn/docker-compose.yaml, which is only read.

Each service block is copied as text, comments included. Three things cannot
survive a split and are rewritten:

  depends_on              Compose cannot depend on a service in another file.
                          The block becomes a comment; the order and the
                          "wait until healthy" move into master-deploy.sh.
  network_mode: service:X becomes container:X, for the same reason.
  ./relative/bind/mounts  are re-pointed at ../../full-download-vpn/.

Networks and named volumes are copied with their definitions unchanged, so a
folder creates them exactly as the single-file stack would.

Nothing is ever deleted: a folder whose service is gone from the source is
reported, not removed. Standard library only, so it runs on the Docker host.
"""
import argparse
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
DEFAULT_SOURCE = os.path.join(HERE, "..", "full-download-vpn", "docker-compose.yaml")
# The single-file stack, seen from inside a service folder.
SOURCE_FROM_SERVICE = "../../full-download-vpn"
# .env.template sets COMPOSE_PROJECT_NAME to this; it is the fallback when
# .env does not set one.
DEFAULT_PROJECT = "mediastack"

PLAN_BEGIN = "# >>> deploy plan"
PLAN_END = "# <<< deploy plan"

TOP_KEY = re.compile(r"^([A-Za-z_][\w.-]*):")
SUB_KEY = re.compile(r"^  ([A-Za-z_][\w.-]*):")
# Keys whose paths or references would need rewriting and are not handled.
UNSUPPORTED = ("build", "env_file", "extends", "volumes_from", "links", "secrets", "configs")


class SplitError(Exception):
    pass


def strip_tail(lines):
    """Drop trailing blank lines."""
    while lines and not lines[-1].strip():
        lines = lines[:-1]
    return lines


def top_sections(lines):
    """Top-level key -> lines of its section (key line included).

    Column-0 comments directly above a key belong to that key, not to the
    section before it; they are returned separately in `lead`.
    """
    starts = [(i, TOP_KEY.match(l).group(1)) for i, l in enumerate(lines) if TOP_KEY.match(l)]
    sections, lead = {}, {}
    for n, (start, key) in enumerate(starts):
        end = starts[n + 1][0] if n + 1 < len(starts) else len(lines)
        body = lines[start:end]
        while body and (not body[-1].strip() or body[-1].startswith("#")):
            body = body[:-1]
        sections[key] = body
        j = start
        while j > 0 and lines[j - 1].startswith("#"):
            j -= 1
        lead[key] = lines[j:start]
    return sections, lead


def sub_blocks(section):
    """Second-level key -> its lines, in file order.

    "  # comment" lines directly above a key travel with that key.
    """
    blocks, order, current, pending = {}, [], None, []
    for line in section[1:]:
        m = SUB_KEY.match(line)
        if m:
            current = m.group(1)
            if current in blocks:
                raise SplitError(f"'{current}' is defined twice")
            blocks[current] = pending + [line]
            order.append(current)
            pending = []
        elif line.startswith("  #"):
            pending.append(line)
        else:
            if pending:
                # a 2-space comment that was not followed by a key after all
                if current is None:
                    raise SplitError(f"unexpected line before the first key: {line!r}")
                blocks[current] += pending
                pending = []
            if current is None:
                if line.strip():
                    raise SplitError(f"unexpected line before the first key: {line!r}")
                continue
            blocks[current].append(line)
    if pending and current is not None:
        blocks[current] += pending
    return {k: strip_tail(v) for k, v in blocks.items()}, order


def parse_depends(items, service):
    """depends_on body -> [[name, condition, restart]]"""
    deps = []
    for line in items:
        text = line.strip()
        if not text or text.startswith("#"):
            continue
        if line.startswith("    - "):
            deps.append([text[2:].strip().strip("\"'"), "started", False])
            continue
        m = re.match(r"^      ([\w.-]+):\s*$", line)
        if m:
            deps.append([m.group(1), "started", False])
            continue
        m = re.match(r"^        (\w+):\s*(\S+)\s*$", line)
        if m and deps:
            key, value = m.group(1), m.group(2).strip("\"'")
            if key == "condition" and value in ("service_healthy", "service_started"):
                deps[-1][1] = value[len("service_"):]
                continue
            if key == "restart" and value in ("true", "false"):
                deps[-1][2] = value == "true"
                continue
        raise SplitError(f"{service}: depends_on line not understood: {line!r}")
    return deps


def split_service(name, block, volume_names):
    """One service block -> (rewritten lines, needs, networks, named volumes).

    needs is a list of (dependency, condition, flag); flag is "netns" when the
    service lives in the dependency's network namespace, "restart" when it has
    to be restarted with it, "" otherwise.
    """
    out, deps, netns = [block[0]], [], None
    networks, volumes = [], []
    section = None
    i = 1
    while i < len(block):
        line = block[i]
        key = re.match(r"^    ([A-Za-z_][\w.-]*):", line)
        if key:
            section = key.group(1)
            if section in UNSUPPORTED:
                raise SplitError(f"{name}: '{section}:' is not handled by the splitter")

        if line.rstrip() == "    depends_on:":
            j = i + 1
            while j < len(block) and (block[j].startswith("    - ") or block[j].startswith("      ")):
                j += 1
            deps = parse_depends(block[i + 1:j], name)
            wanted = ", ".join(f"{d} ({c})" for d, c, _ in deps)
            out.append(f"    # Needs {wanted}. depends_on cannot point into another")
            out.append("    # compose file, so ../master-deploy.sh starts and waits for it instead.")
            i = j
            continue

        m = re.match(r"^    network_mode:\s*[\"']?service:([\w.-]+)[\"']?\s*$", line)
        if m:
            netns = m.group(1)
            out.append(f"    network_mode: container:{netns}  # service:{netns} in the single-file stack")
            i += 1
            continue

        if section == "networks" and not key:
            m = re.match(r"^    - ([\w.-]+)\s*$", line) or re.match(r"^      ([\w.-]+):", line)
            if m:
                networks.append(m.group(1))
        if section == "volumes" and not key:
            m = re.match(r"^    - ([\"']?)\./(.*)$", line)
            if m:
                line = f"    - {m.group(1)}{SOURCE_FROM_SERVICE}/{m.group(2)}"
            m = re.match(r"^    - [\"']?([\w.-]+):", line)
            if m and m.group(1) in volume_names:
                volumes.append(m.group(1))
        out.append(line)
        i += 1

    needs = []
    for dep, cond, restart in deps:
        flag = "netns" if dep == netns else ("restart" if restart else "")
        needs.append((dep, cond, flag))
    if netns and netns not in [d for d, _, _ in deps]:
        needs.append((netns, "started", "netns"))
    return out, needs, networks, volumes


def header(name, needs):
    wanted = ", ".join(f"{d} ({c})" for d, c, _ in needs) or "nothing"
    return [
        f"# {name} - one service of the MediaStack, split out of",
        f"# {SOURCE_FROM_SERVICE}/docker-compose.yaml by ../split-compose.py.",
        "#",
        "# ../master-deploy.sh brings the folders up in dependency order.",
        '# "docker compose up -d" in this folder also works once what this service',
        f"# needs is running: {wanted}",
        "#",
        "# Every folder uses the same compose project as the single-file stack",
        "# (COMPOSE_PROJECT_NAME in .env, otherwise the name below). Containers,",
        "# networks and the database volume are therefore the same ones, not copies.",
        "# Never add --remove-orphans to a command in this folder: to this file",
        "# every other service is an orphan, and the flag would remove them all.",
        "#",
        "# ../split-compose.py regenerates this file from the single-file stack and",
        "# overwrites anything edited here.",
        f"name: {DEFAULT_PROJECT}",
        "",
    ]


def build(source):
    """source path -> ({service: file text}, [(service, needs)])"""
    with open(source, encoding="utf-8") as fh:
        lines = fh.read().split("\n")
    sections, lead = top_sections(lines)
    for key in ("services",):
        if key not in sections:
            raise SplitError(f"no top-level '{key}:' in {source}")
    unknown = set(sections) - {"services", "networks", "volumes", "name"} - {k for k in sections if k.startswith("x-")}
    if unknown:
        raise SplitError(f"top-level keys not handled by the splitter: {', '.join(sorted(unknown))}")

    extensions = []
    for key in sections:
        if key.startswith("x-"):
            extensions += lead[key] + sections[key] + [""]

    net_blocks, _ = sub_blocks(sections["networks"]) if "networks" in sections else ({}, [])
    vol_blocks, _ = sub_blocks(sections["volumes"]) if "volumes" in sections else ({}, [])
    svc_blocks, order = sub_blocks(sections["services"])

    files, plan = {}, []
    for name in order:
        body, needs, networks, volumes = split_service(name, svc_blocks[name], set(vol_blocks))
        for dep, _, flag in needs:
            if dep not in svc_blocks:
                raise SplitError(f"{name}: needs '{dep}', which is not a service")
            if flag == "netns":
                # container:<name> only finds the dependency if its container
                # is called what the service is called.
                cn = [l.split(":", 1)[1].strip() for l in svc_blocks[dep] if l.startswith("    container_name:")]
                if cn != [dep]:
                    raise SplitError(f"{name}: '{dep}' must set container_name: {dep}")
        text = header(name, needs) + extensions
        if networks:
            text.append("networks:")
            for net in networks:
                if net not in net_blocks:
                    raise SplitError(f"{name}: network '{net}' is not defined")
                text += net_blocks[net]
            text.append("")
        text += ["services:"] + body
        if volumes:
            text += ["", "volumes:"]
            for vol in volumes:
                text += vol_blocks[vol]
        files[name] = "\n".join(text) + "\n"
        plan.append((name, needs))
    return files, plan


def plan_lines(plan):
    width = max(len(name) for name, _ in plan)
    rows = []
    for name, needs in plan:
        wanted = " ".join(":".join(p for p in (d, c, f) if p) for d, c, f in needs)
        rows.append(f'    "{(name.ljust(width + 2) + wanted).rstrip()}"')
    return ["DEPLOY_PLAN=("] + rows + [")"]


def with_plan(script_text, plan):
    """master-deploy.sh text with the table between the markers replaced."""
    lines = script_text.split("\n")
    try:
        begin = next(i for i, l in enumerate(lines) if l.startswith(PLAN_BEGIN))
        end = next(i for i, l in enumerate(lines) if l.startswith(PLAN_END))
    except StopIteration:
        raise SplitError("master-deploy.sh has no '>>> deploy plan' / '<<< deploy plan' markers")
    return "\n".join(lines[:begin + 1] + plan_lines(plan) + lines[end:])


def read(path):
    try:
        with open(path, encoding="utf-8") as fh:
            return fh.read()
    except FileNotFoundError:
        return None


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--check", action="store_true", help="write nothing; report differences")
    ap.add_argument("--quiet", action="store_true", help="with --check: print only the differing paths")
    ap.add_argument("--source", default=DEFAULT_SOURCE, help=argparse.SUPPRESS)
    ap.add_argument("--out", default=HERE, help=argparse.SUPPRESS)
    args = ap.parse_args()

    try:
        files, plan = build(args.source)
        wanted = {os.path.join(name, "docker-compose.yaml"): text for name, text in files.items()}
        deploy = read(os.path.join(args.out, "master-deploy.sh"))
        if deploy is not None:
            wanted["master-deploy.sh"] = with_plan(deploy, plan)
    except (SplitError, OSError) as err:
        print(f"split-compose: {err}", file=sys.stderr)
        return 2

    differs = [rel for rel, text in wanted.items() if read(os.path.join(args.out, rel)) != text]
    extra = sorted(
        d for d in os.listdir(args.out)
        if os.path.isfile(os.path.join(args.out, d, "docker-compose.yaml")) and d not in files
    )

    if args.check:
        for rel in differs:
            print(rel if args.quiet else f"differs from the single-file stack: {rel}")
        for d in extra:
            print(f"{d}/" if args.quiet else f"no such service in the single-file stack: {d}/")
        if not differs and not extra and not args.quiet:
            print(f"In sync: {len(files)} services.")
        return 1 if differs or extra else 0

    for rel in differs:
        path = os.path.join(args.out, rel)
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, "w", encoding="utf-8") as fh:
            fh.write(wanted[rel])
        print(f"wrote {rel}")
    for d in extra:
        print(f"left alone: {d}/ (no such service in the single-file stack)")
    print(f"{len(files)} services, {len(differs)} file(s) written.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
