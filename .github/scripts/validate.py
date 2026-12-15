#!/usr/bin/env python3
"""Repository checks for the full-download-vpn stack.

Run from the repository root:   python3 .github/scripts/validate.py
Needs: docker compose (no daemon required), PyYAML, bash.

Each check exists because the thing it guards was broken, or exposed
something, at least once. It keeps those fixes from quietly regressing.
"""
import json
import os
import re
import subprocess
import sys
import tempfile

import yaml

STACK = "full-download-vpn"
ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
os.chdir(os.path.join(ROOT, STACK))

# Services that may publish on every interface: native clients must reach them.
ALL_INTERFACES_OK = {"traefik", "plex", "jellyfin"}
# Services that may hold the Docker socket. Everything else goes through socket-proxy.
DOCKER_SOCKET_OK = {"socket-proxy", "portainer"}
# Variables restart.sh generates on a real host; CI has to supply them itself.
GENERATED = ("OPENWEBUI_SECRET_KEY", "OPENWEBUI_OIDC_SECRET")

failures = []


def check(name):
    def wrap(fn):
        before = len(failures)
        try:
            fn()
        except Exception as exc:  # noqa: BLE001 - report, keep checking
            failures.append(f"{name}: {type(exc).__name__}: {exc}")
        status = "ok  " if len(failures) == before else "FAIL"
        print(f"[{status}] {name}")
        return fn
    return wrap


def fail(msg):
    failures.append(msg)


def run(*cmd, **kw):
    return subprocess.run(cmd, capture_output=True, text=True, **kw)


def template_env(path):
    """.env.template plus the secrets restart.sh would have generated."""
    text = open(".env.template").read()
    for var in GENERATED:
        text = re.sub(rf"(?m)^{var}=.*$", f"{var}=ci-placeholder", text)
    open(path, "w").write(text)


work = tempfile.mkdtemp(prefix="validate-")
env_file = os.path.join(work, "ci.env")
template_env(env_file)

compose = {}


@check("compose file renders from .env.template")
def _():
    res = run("docker", "compose", "--env-file", env_file, "config", "--format", "json")
    if res.returncode != 0:
        fail("docker compose config failed:\n" + res.stderr.strip()[-1500:])
        return
    compose.update(json.loads(res.stdout))


@check(".env.template alone is enough to start (no other required variable)")
def _():
    res = run("docker", "compose", "--env-file", ".env.template", "config", "-q")
    missing = sorted(set(re.findall(r"required variable (\w+)", res.stderr)))
    extra = [m for m in missing if m not in GENERATED]
    if extra:
        fail("required by docker-compose.yaml but absent or empty in .env.template: " + ", ".join(extra))


@check("every image is pinned to a version or a digest")
def _():
    for n, line in enumerate(open("docker-compose.yaml"), 1):
        m = re.match(r"\s+image:\s*(\S+)", line)
        if not m:
            continue
        ref = m.group(1)
        if "@sha256:" in ref or "${" in ref:
            continue
        tag = ref.rsplit(":", 1)[1] if ":" in ref.split("/")[-1] else "latest"
        if not re.search(r"\d+\.\d+", tag):
            fail(f"docker-compose.yaml:{n}: floating image tag '{ref}' (pin a version, ideally tag@sha256:...)")


@check("published ports name the address they bind to")
def _():
    for name, svc in compose.get("services", {}).items():
        for port in svc.get("ports", []):
            host_ip = port.get("host_ip")
            if host_ip in (None, "", "0.0.0.0", "::") and name not in ALL_INTERFACES_OK:
                fail(f"service '{name}' publishes {port.get('published')} on every interface; "
                     "bind it to ${APP_BIND_IP:-127.0.0.1} or add the service to ALL_INTERFACES_OK with a reason")


@check("only socket-proxy and portainer mount the Docker socket")
def _():
    for name, svc in compose.get("services", {}).items():
        for vol in svc.get("volumes", []):
            if "docker.sock" in str(vol.get("source", "")) and name not in DOCKER_SOCKET_OK:
                fail(f"service '{name}' mounts the Docker socket; use DOCKER_HOST=tcp://socket-proxy:2375 instead")


@check("every service has bounded logging")
def _():
    for name, svc in compose.get("services", {}).items():
        if not svc.get("logging"):
            fail(f"service '{name}' has no logging configuration (add 'logging: *default-logging')")


@check("PostgreSQL and Valkey are not on the front network")
def _():
    for name in ("postgresql", "valkey"):
        nets = set((compose.get("services", {}).get(name, {}).get("networks") or {}).keys())
        if "mediastack" in nets:
            fail(f"service '{name}' is attached to the front network 'mediastack'")


rendered = os.path.join(work, "rendered")
traefik = {}


@check("Traefik and CrowdSec files render with no placeholder left")
def _():
    res = run("./install-traefik-config.sh", "--render-only", rendered, env={**os.environ, "ENV_FILE": env_file})
    if res.returncode != 0:
        fail("install-traefik-config.sh --render-only failed:\n" + (res.stderr or res.stdout).strip()[-1500:])
        return
    for dirpath, _dirs, files in os.walk(rendered):
        for f in files:
            path = os.path.join(dirpath, f)
            doc = yaml.safe_load(open(path))
            if not isinstance(doc, dict):
                fail(f"{os.path.relpath(path, rendered)} is not a YAML mapping")
            if dirpath.endswith("traefik") and f != "traefik.yaml":
                traefik[f] = doc


@check("Traefik source files carry placeholders, not deployment values")
def _():
    zone = re.search(r"(?m)^CLOUDFLARE_DNS_ZONE=(\S+)", open(".env.template").read()).group(1)
    for f in sorted(os.listdir(".")):
        if not re.match(r"traefik-.*\.yaml$", f):
            continue
        text = open(f).read()
        # A Host(`name.something`) rule must use the placeholder.
        for m in re.finditer(r"Host\(`([^`]+)`\)", text):
            if not m.group(1).endswith("__DNS_ZONE__"):
                fail(f"{f}: Host rule '{m.group(1)}' has a literal domain; use <name>.__DNS_ZONE__")
        if zone in text:
            fail(f"{f}: contains the template domain '{zone}' literally")


@check("no Traefik router, service or middleware is defined twice")
def _():
    for kind in ("routers", "services", "middlewares"):
        seen = {}
        for fname, doc in traefik.items():
            for name in ((doc.get("http") or {}).get(kind) or {}):
                if name in seen:
                    fail(f"{kind[:-1]} '{name}' is defined in both {seen[name]} and {fname}; "
                         "Traefik keeps the first and silently skips the other")
                seen[name] = fname


@check("every Traefik router points at a middleware and a service that exist")
def _():
    if not compose or not traefik:
        fail("skipped: needs the compose file and the Traefik files to render first")
        return
    http = {"routers": {}, "services": {}, "middlewares": {}}
    for doc in traefik.values():
        for kind in http:
            http[kind].update((doc.get("http") or {}).get(kind) or {})

    # Services and middlewares the docker provider will create, from the compose labels.
    docker_services, docker_routers = set(), {}
    for name, svc in compose.get("services", {}).items():
        labels = svc.get("labels") or {}
        for key, value in labels.items():
            m = re.match(r"traefik\.http\.services\.([^.]+)\.", key)
            if m:
                docker_services.add(m.group(1))
            m = re.match(r"traefik\.http\.routers\.([^.]+)\.(middlewares|service)$", key)
            if m:
                docker_routers.setdefault(m.group(1), {})[m.group(2)] = value

    def check_refs(origin, middlewares, service):
        for mw in middlewares:
            mw_name, _, provider = mw.partition("@")
            if provider in ("file", "") and mw_name not in http["middlewares"]:
                fail(f"{origin}: middleware '{mw}' does not exist")
        svc_name, _, provider = (service or "").partition("@")
        if provider == "internal" or not service:
            return
        if provider == "docker" and svc_name not in docker_services:
            fail(f"{origin}: service '{service}' does not exist (no such labels in docker-compose.yaml)")
        if provider in ("file", "") and origin.startswith("file") and svc_name not in http["services"]:
            fail(f"{origin}: service '{service}' does not exist")

    for name, router in http["routers"].items():
        check_refs(f"file router '{name}'", router.get("middlewares") or [], router.get("service"))
        if "traefik-bouncer@file" not in (router.get("middlewares") or []) and "traefik-bouncer" not in (router.get("middlewares") or []):
            fail(f"file router '{name}' does not carry traefik-bouncer@file")
    for name, router in docker_routers.items():
        mws = [m for m in router.get("middlewares", "").split(",") if m]
        check_refs(f"docker router '{name}'", mws, None)


@check("shell scripts parse")
def _():
    for f in sorted(os.listdir(".")):
        if f.endswith(".sh"):
            res = run("bash", "-n", f)
            if res.returncode != 0:
                fail(f"{f}: {res.stderr.strip()}")


@check("python scripts compile")
def _():
    targets = [f for f in sorted(os.listdir(".")) if f.endswith(".py")] + ["statuspage/app.py"]
    for f in targets:
        try:
            compile(open(f).read(), f, "exec")
        except SyntaxError as exc:
            fail(f"{f}: {exc}")


@check("every seperate-services folder renders from .env.template")
def _():
    split = os.path.join(ROOT, "seperate-services")
    if not os.path.isdir(split):
        return
    for name in sorted(os.listdir(split)):
        folder = os.path.join(split, name)
        if not os.path.isfile(os.path.join(folder, "docker-compose.yaml")):
            continue
        res = run("docker", "compose", "--env-file", env_file, "config", "-q", cwd=folder)
        if res.returncode != 0:
            fail(f"seperate-services/{name}: " + res.stderr.strip()[-500:])


@check("no broken submodule pointers")
def _():
    res = run("git", "ls-files", "-s", cwd=ROOT)
    links = [line.split("\t", 1)[1] for line in res.stdout.splitlines() if line.startswith("160000")]
    if links and not os.path.exists(os.path.join(ROOT, ".gitmodules")):
        fail("gitlinks without .gitmodules: " + ", ".join(links))


print()
if failures:
    print(f"{len(failures)} problem(s):")
    for f in failures:
        print("  - " + f.replace("\n", "\n    "))
    sys.exit(1)
print("All checks passed.")
