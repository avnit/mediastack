#!/usr/bin/env bash
#
# master-deploy.sh - go into each service folder and run "docker compose up -d",
# in dependency order, checking the state of every service on the way.
#
#     ./master-deploy.sh                     every service
#     ./master-deploy.sh sonarr radarr       these, and first whatever they need
#     ./master-deploy.sh status              state of every service; changes nothing
#     ./master-deploy.sh plan [service...]   the order and what each one waits for; changes nothing
#
#     --timeout SECONDS   how long to wait for a service that others need (default 180)
#
# For each service, in order:
#   1. Every service it needs must have reached the required state ("started"
#      or "healthy"). If one has not, this service is skipped, and so is
#      everything that needs it; unrelated services still go ahead.
#   2. cd <service> && docker compose up -d
#   3. A service that lives in another container's network (the VPN clients
#      behind gluetun) is recreated if that container has been replaced, and
#      restarted if it has been restarted, because it is otherwise left
#      attached to a network that no longer exists.
#   4. A service marked "restart" is restarted when what it needs was
#      replaced or restarted by this run (depends_on: restart: true).
#   5. If something later needs this service, wait for it to be started/healthy.
# A table of final states is printed at the end; the exit status is 0 only if
# every service asked for is running.
#
# The only commands here that change anything are "docker compose up -d" and
# "docker compose restart". Nothing is stopped, removed or pruned; a container
# is replaced only where "up -d" itself does that because its definition
# changed, or in case 3 above.
#
# The folders share one compose project with ../full-download-vpn, so on a host
# where that stack is running its containers are taken over in place. See
# README.md here before the first run.
#
set -uo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STACK_DIR="$(cd "$HERE/.." && pwd)/full-download-vpn"

# Each row:  service  [needs ...]
# A need is  name:condition[:flag]
#   condition  started   the container is running
#              healthy   its health check passes
#   flag       restart   restart this service when the needed one was replaced
#                        or restarted during the run
#              netns     this service uses the needed container's network
#                        (network_mode: container:<name>)
# Written by ./split-compose.py from depends_on and network_mode in
# ../full-download-vpn/docker-compose.yaml; "./split-compose.py --check"
# reports when the two disagree.
# >>> deploy plan
DEPLOY_PLAN=(
    "socket-proxy"
    "postgresql"
    "guacamole             postgresql:healthy:restart"
    "guacd                 postgresql:healthy:restart"
    "valkey"
    "authentik             postgresql:healthy:restart valkey:healthy:restart"
    "authentik-worker      postgresql:healthy:restart valkey:healthy:restart"
    "traefik               socket-proxy:started"
    "traefik-certs-dumper"
    "crowdsec              traefik:started"
    "prometheus            crowdsec:started"
    "grafana               crowdsec:started"
    "tailscale"
    "gluetun"
    "bazarr                gluetun:healthy:netns"
    "chromium"
    "ddns-updater"
    "filebot               gluetun:healthy:netns"
    "flaresolverr          gluetun:healthy:netns"
    "heimdall"
    "homarr                socket-proxy:started"
    "jellyfin"
    "lazylibrarian         gluetun:healthy:netns"
    "lidarr                gluetun:healthy:netns"
    "mylar                 gluetun:healthy:netns"
    "plex"
    "portainer"
    "prowlarr              gluetun:healthy:netns"
    "qbittorrent           gluetun:healthy:netns"
    "radarr                gluetun:healthy:netns"
    "readarr               gluetun:healthy:netns"
    "sabnzbd               gluetun:healthy:netns"
    "seerr                 gluetun:healthy:netns"
    "sonarr                gluetun:healthy:netns"
    "statuspage            socket-proxy:started"
    "open-webui"
    "tdarr                 gluetun:healthy:netns"
    "tdarr-node            gluetun:healthy:netns"
    "unpackerr"
    "whisparr              gluetun:healthy:netns"
    "playarr"
)
# <<< deploy plan

TIMEOUT=180
# Every other service of the project is an "orphan" from one folder's point of
# view. Without this, each command prints a warning that recommends
# --remove-orphans, which would remove them.
export COMPOSE_IGNORE_ORPHANS=true

say()  { printf '%s\n' "$*"; }
warn() { printf 'WARNING: %s\n' "$*" >&2; }
die()  { printf '\nERROR: %s\n\n' "$*" >&2; exit 2; }

usage() { sed -n '2,12p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; }

# ------------------------------------------------------------------------------
# The plan
# ------------------------------------------------------------------------------
declare -A NEEDS=()
ALL=()
for row in "${DEPLOY_PLAN[@]}"; do
    read -r svc needs <<<"$row"
    ALL+=("$svc")
    NEEDS[$svc]="$needs"
done
[ "${#ALL[@]}" -gt 0 ] || die "The deploy plan is empty. Run ./split-compose.py."

is_service() { [ -n "${NEEDS[$1]+x}" ]; }

# order SERVICE... -> ORDERED: the services and everything they need, each one
# after what it needs.
declare -A SEEN=()
ORDERED=()
visit() {
    local svc=$1 need
    case "${SEEN[$svc]:-}" in
        done) return 0 ;;
        open) die "Dependency loop in the deploy plan at '$svc'." ;;
    esac
    is_service "$svc" || die "'$svc' is needed by another service but is not in the deploy plan."
    SEEN[$svc]=open
    for need in ${NEEDS[$svc]}; do
        visit "${need%%:*}"
    done
    SEEN[$svc]="done"
    ORDERED+=("$svc")
}
order() {
    local svc
    SEEN=()
    ORDERED=()
    for svc in "$@"; do visit "$svc"; done
}

# strongest_need SERVICE -> healthy | started | "" : the most that any service
# in this run requires of SERVICE.
strongest_need() {
    local target=$1 svc need level=""
    for svc in "${ORDERED[@]}"; do
        for need in ${NEEDS[$svc]}; do
            [ "${need%%:*}" = "$target" ] || continue
            IFS=: read -r _ cond _ <<<"$need"
            [ "$cond" = healthy ] && { echo healthy; return; }
            level=started
        done
    done
    echo "$level"
}

# ------------------------------------------------------------------------------
# Container state
# ------------------------------------------------------------------------------
inspect() { docker container inspect --format "$2" "$1" 2>/dev/null; }

# state NAME -> missing | running | healthy | starting | unhealthy | exited:CODE
#               | restarting | created | paused | dead
# "running" means running with no health check defined.
state() {
    local raw status health code
    raw=$(inspect "$1" '{{.State.Status}} {{if .State.Health}}{{.State.Health.Status}}{{else}}-{{end}} {{.State.ExitCode}}') || true
    [ -n "$raw" ] || { echo missing; return; }
    read -r status health code <<<"$raw"
    case "$status" in
        running)
            case "$health" in
                healthy|unhealthy|starting) echo "$health" ;;
                *) echo running ;;
            esac ;;
        exited) echo "exited:$code" ;;
        *) echo "$status" ;;
    esac
}

is_up() { case "$1" in running|healthy|starting|unhealthy) return 0 ;; esac; return 1; }

# Identity plus start time: changes when a container is replaced or restarted.
fingerprint() { inspect "$1" '{{.Id}} {{.State.StartedAt}}' || true; }

# RFC 3339 timestamp -> nanoseconds, for comparing. Empty if it cannot be read.
nanos() { date -u -d "$1" +%s%N 2>/dev/null || true; }

# older FIELD A B -> true when container A's timestamp FIELD is before B's.
older() {
    local a b
    a=$(nanos "$(inspect "$2" "{{$1}}")")
    b=$(nanos "$(inspect "$3" "{{$1}}")")
    [ -n "$a" ] && [ -n "$b" ] && [ "$a" -lt "$b" ]
}

# wait_for NAME CONDITION -> 0 once reached; 1 if the container is gone,
# stopped, or the timeout passes.
wait_for() {
    local name=$1 cond=$2 deadline=$((SECONDS + TIMEOUT)) st last=""
    while :; do
        st=$(state "$name")
        case "$st" in
            healthy) return 0 ;;
            running)
                # No health check to consult: running is all there is to know.
                return 0 ;;
            starting|unhealthy)
                [ "$cond" = started ] && return 0 ;;
            restarting) ;;
            *)  say "    $name is '$st'."
                return 1 ;;
        esac
        if [ "$st" != "$last" ]; then
            say "    waiting for $name to be $cond (now: $st, up to ${TIMEOUT}s) ..."
            last=$st
        fi
        if [ "$SECONDS" -ge "$deadline" ]; then
            say "    $name is still '$st' after ${TIMEOUT}s."
            return 1
        fi
        sleep 2
    done
}

# ------------------------------------------------------------------------------
# Commands that change nothing
# ------------------------------------------------------------------------------
describe_needs() {
    local need dep cond flag out=""
    for need in ${NEEDS[$1]}; do
        IFS=: read -r dep cond flag <<<"$need"
        out+="${out:+, }$dep $cond"
    done
    echo "${out:--}"
}

cmd_plan() {
    local n=0 svc
    printf '%-4s %-22s %s\n' "#" "SERVICE" "STARTS AFTER"
    for svc in "${ORDERED[@]}"; do
        n=$((n + 1))
        printf '%-4s %-22s %s\n' "$n" "$svc" "$(describe_needs "$svc")"
    done
}

cmd_status() {
    local svc st bad=0
    command -v docker >/dev/null 2>&1 || die "docker is not installed or not on PATH."
    printf '%-22s %-14s %s\n' "SERVICE" "STATE" "NEEDS"
    for svc in "${ORDERED[@]}"; do
        st=$(state "$svc")
        case "$st" in running|healthy|starting) ;; *) bad=1 ;; esac
        printf '%-22s %-14s %s\n' "$svc" "$st" "$(describe_needs "$svc")"
    done
    return "$bad"
}

# ------------------------------------------------------------------------------
# Before anything is changed
# ------------------------------------------------------------------------------
# One .env for every folder. Compose reads ".env" from the folder it runs in,
# so each folder gets a link to the shared file; that is also what makes a
# hand-run "docker compose up -d" inside a folder work.
ENV_TARGET=""   # what a folder's .env link points at
ENV_FILE=""     # the same file, as a path usable from here
find_env() {
    if [ -n "${MEDIASTACK_ENV_FILE:-}" ]; then
        [ -f "$MEDIASTACK_ENV_FILE" ] || die "MEDIASTACK_ENV_FILE=$MEDIASTACK_ENV_FILE does not exist."
        ENV_FILE="$(cd "$(dirname "$MEDIASTACK_ENV_FILE")" && pwd)/$(basename "$MEDIASTACK_ENV_FILE")"
        ENV_TARGET="$ENV_FILE"
    elif [ -f "$HERE/.env" ]; then
        ENV_FILE="$HERE/.env"
        ENV_TARGET="../.env"
    elif [ -f "$STACK_DIR/.env" ]; then
        ENV_FILE="$STACK_DIR/.env"
        ENV_TARGET="../../full-download-vpn/.env"
    else
        die "No .env found. Looked for $HERE/.env and $STACK_DIR/.env.
       Use the .env of the single-file stack, or start from
       ../full-download-vpn/.env.template."
    fi
}

link_env() {
    local svc dir
    for svc in "${ORDERED[@]}"; do
        dir="$HERE/$svc"
        if [ -L "$dir/.env" ] && [ ! -e "$dir/.env" ]; then
            die "$svc/.env is a link to a file that does not exist: $(readlink "$dir/.env")"
        fi
        # An existing .env, link or file, is left as it is.
        [ -e "$dir/.env" ] || ln -s "$ENV_TARGET" "$dir/.env" || die "Cannot create $svc/.env"
    done
}

# Render every folder first. A missing variable or a broken file stops the run
# here, before the first container is touched. Also learns the project name.
PROJECT=""
preflight_render() {
    local svc out name failed=0
    for svc in "${ORDERED[@]}"; do
        [ -f "$HERE/$svc/docker-compose.yaml" ] || die "$svc/docker-compose.yaml is missing. Run ./split-compose.py."
        if ! out=$(cd "$HERE/$svc" && docker compose config 2>&1); then
            say "$svc: docker compose config failed:"
            printf '%s\n' "$out" | sed 's/^/    /'
            failed=1
            continue
        fi
        name=$(printf '%s\n' "$out" | sed -n 's/^name: //p' | head -n 1)
        if [ -n "$PROJECT" ] && [ "$name" != "$PROJECT" ]; then
            die "$svc deploys as compose project '$name' but the folders before it as '$PROJECT'.
       They must share one project. Check for a different .env in $svc/."
        fi
        PROJECT=$name
    done
    [ "$failed" -eq 0 ] || die "Fix the above first. Nothing was changed."
}

# A container with the right name that belongs to another compose project (or
# to none) cannot be taken over, and "up -d" would stop on the name clash
# half-way through the list. Find that out first.
preflight_ownership() {
    local svc owner clash=0 other=""
    for svc in "${ORDERED[@]}"; do
        [ "$(state "$svc")" = missing ] && continue
        owner=$(inspect "$svc" '{{index .Config.Labels "com.docker.compose.project"}}') || true
        [ "$owner" = "$PROJECT" ] && continue
        if [ -z "$owner" ]; then
            say "  $svc: the container was not created by docker compose"
        else
            say "  $svc: the container belongs to compose project '$owner'"
            other=$owner
        fi
        clash=1
    done
    [ "$clash" -eq 0 ] && return 0
    say
    say "These folders deploy as compose project '$PROJECT', so the containers above"
    say "would clash by name. Nothing was changed."
    if [ -n "$other" ]; then
        say
        say "To take the running stack over in place, put this in $ENV_FILE"
        say "and run again (it is the name that stack already uses, so nothing changes for it):"
        say
        say "    COMPOSE_PROJECT_NAME=$other"
    fi
    say
    exit 2
}

# The folders are copies of the single-file stack. Say so when they have
# drifted apart; it may be deliberate, so this only warns.
warn_drift() {
    local out
    command -v python3 >/dev/null 2>&1 || return 0
    [ -f "$HERE/split-compose.py" ] || return 0
    out=$(python3 "$HERE/split-compose.py" --check --quiet 2>/dev/null) && return 0
    [ -n "$out" ] || return 0
    warn "these differ from ../full-download-vpn/docker-compose.yaml:"
    printf '%s\n' "$out" | sed 's/^/           /' >&2
    say "         ./split-compose.py rewrites them from that file. Deploying them as they are." >&2
    say >&2
}

# ------------------------------------------------------------------------------
# Deploy
# ------------------------------------------------------------------------------
declare -A RESULT=()    # service -> ok | failed: why | skipped: why
declare -A REACHED=()   # service -> started | healthy
declare -A CHANGED=()   # service -> 1 when replaced or restarted in this run

compose_in() {
    local svc=$1
    shift
    ( cd "$HERE/$svc" && docker compose "$@" )
}

deploy() {
    local svc=$1 need dep cond flag before after level
    local -a up=(up -d)

    # 1. what it needs
    for need in ${NEEDS[$svc]}; do
        IFS=: read -r dep cond flag <<<"$need"
        if [ "${REACHED[$dep]:-}" != healthy ] && { [ "$cond" = healthy ] || [ -z "${REACHED[$dep]:-}" ]; }; then
            RESULT[$svc]="skipped: needs $dep to be $cond"
            say "    skipped: needs $dep to be $cond"
            return
        fi
    done

    before=$(fingerprint "$svc")

    # 3a. attached to a container that has since been replaced
    for need in ${NEEDS[$svc]}; do
        IFS=: read -r dep cond flag <<<"$need"
        [ "$flag" = netns ] && [ -n "$before" ] || continue
        if older .Created "$svc" "$dep"; then
            say "    $dep has been replaced since $svc was created; recreating $svc to join its network"
            up+=(--force-recreate)
            break
        fi
    done

    # 2. the deployment itself
    if ! compose_in "$svc" "${up[@]}"; then
        RESULT[$svc]="failed: docker compose ${up[*]} returned an error"
        return
    fi
    after=$(fingerprint "$svc")

    # 3b and 4. started before something it has to be restarted with
    if [ -n "$before" ] && [ "$before" = "$after" ]; then
        for need in ${NEEDS[$svc]}; do
            IFS=: read -r dep cond flag <<<"$need"
            case "$flag" in
                netns)   older .State.StartedAt "$svc" "$dep" || continue
                         say "    $dep has restarted since $svc started; restarting $svc to rejoin its network" ;;
                restart) [ -n "${CHANGED[$dep]:-}" ] || continue
                         say "    $dep was replaced or restarted; restarting $svc" ;;
                *)       continue ;;
            esac
            if ! compose_in "$svc" restart; then
                RESULT[$svc]="failed: docker compose restart returned an error"
                return
            fi
            after=$(fingerprint "$svc")
            break
        done
    fi
    [ "$before" = "$after" ] || CHANGED[$svc]=1

    # 5. the state others need it in
    level=$(strongest_need "$svc")
    if ! wait_for "$svc" started; then
        RESULT[$svc]="failed: not running after docker compose up -d"
        return
    fi
    REACHED[$svc]=started
    if [ "$level" = healthy ]; then
        if wait_for "$svc" healthy; then
            REACHED[$svc]=healthy
        else
            RESULT[$svc]="failed: did not become healthy"
            return
        fi
    fi
    RESULT[$svc]=ok
}

cmd_up() {
    local svc n=0 total st bad=0 note

    command -v docker >/dev/null 2>&1 || die "docker is not installed or not on PATH."
    docker compose version >/dev/null 2>&1 || die "'docker compose' (the v2 plugin) is not available."
    docker info >/dev/null 2>&1 || die "Cannot talk to the Docker daemon. Run as a user who can (root, or a member of the docker group)."

    find_env
    link_env
    say "Environment file: $ENV_FILE"
    say "Checking that every compose file renders ..."
    preflight_render
    say "Compose project:  $PROJECT"
    preflight_ownership
    warn_drift

    total=${#ORDERED[@]}
    for svc in "${ORDERED[@]}"; do
        n=$((n + 1))
        say
        say "==> [$n/$total] $svc   (after: $(describe_needs "$svc"))"
        deploy "$svc"
    done

    say
    say "Final state"
    printf '%-22s %-14s %s\n' "SERVICE" "STATE" "RESULT"
    for svc in "${ORDERED[@]}"; do
        st=$(state "$svc")
        note=${RESULT[$svc]:-failed: not attempted}
        if [ "$note" = ok ]; then
            case "$st" in
                running|healthy) ;;
                starting)  note="ok (health check has not passed yet)" ;;
                unhealthy) note="problem: health check is failing"; bad=1 ;;
                *)         note="problem: stopped again after starting"; bad=1 ;;
            esac
        else
            bad=1
        fi
        printf '%-22s %-14s %s\n' "$svc" "$st" "$note"
    done
    say
    if [ "$bad" -eq 0 ]; then
        say "All $total services are up."
    else
        say "Not everything is up - see RESULT above. \"docker logs <service>\" shows why a service is failing."
    fi
    return "$bad"
}

# ------------------------------------------------------------------------------
# Arguments
# ------------------------------------------------------------------------------
COMMAND=up
SERVICES=()
while [ $# -gt 0 ]; do
    case "$1" in
        up|status|plan)
            if [ "${#SERVICES[@]}" -eq 0 ] && ! is_service "$1"; then COMMAND=$1; else SERVICES+=("$1"); fi ;;
        --timeout)
            [ $# -ge 2 ] || die "--timeout needs a number of seconds."
            TIMEOUT=$2
            shift ;;
        --timeout=*) TIMEOUT=${1#*=} ;;
        -h|--help) usage; exit 0 ;;
        -*) die "Unknown option: $1 (try --help)" ;;
        *)  SERVICES+=("$1") ;;
    esac
    shift
done
case "$TIMEOUT" in ''|*[!0-9]*) die "--timeout needs a whole number of seconds, not '$TIMEOUT'." ;; esac

for svc in "${SERVICES[@]}"; do
    is_service "$svc" || die "'$svc' is not a service here. \"$0 plan\" lists them."
done
if [ "${#SERVICES[@]}" -eq 0 ] || [ "$COMMAND" = status ]; then
    order "${ALL[@]}"
else
    order "${SERVICES[@]}"
fi

case "$COMMAND" in
    plan)   cmd_plan ;;
    status) cmd_status ;;
    up)     cmd_up ;;
esac
