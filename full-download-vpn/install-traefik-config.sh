#!/usr/bin/env bash
#
# install-traefik-config.sh — render the Traefik and CrowdSec configuration
# files in this directory and install them under FOLDER_FOR_DATA.
#
#     ./install-traefik-config.sh                  # render and install
#     ./install-traefik-config.sh --render-only D  # render into directory D, touch nothing live
#
# Run by ./restart.sh, and safe to run on its own: Traefik's file provider
# watches the directory, so every file except traefik.yaml (static
# configuration) takes effect within seconds, without a restart.
#
# Why this exists
#   The repository copies carry placeholders instead of deployment values:
#
#     __DNS_ZONE__            CLOUDFLARE_DNS_ZONE
#     __DOCKER_HOST_IP__      LOCAL_DOCKER_IP
#     __DOCKER_GATEWAY__      DOCKER_GATEWAY
#     __CROWDSEC_LAPI_KEY__   CROWDSEC_LAPI_KEY   (a secret; never committed)
#
#   Traefik's file provider does not expand ${VAR}, so the values are baked in
#   here. A file copied into place by hand would still contain the placeholders
#   and would match no hostname at all, so always use this script.
#
# A live file that differs from what is about to be installed is kept as
# <name>.bak.<timestamp> next to it, so an edit made in place is recoverable.
# ENV_FILE can point at a different env file (CI renders from .env.template).
#
set -euo pipefail

cd "$( dirname "${BASH_SOURCE[0]}" )"

ENV_FILE="${ENV_FILE:-.env}"
RENDER_ONLY=""

# source file               destination under FOLDER_FOR_DATA   mode  owner
FILES=(
    "traefik-static.yaml      traefik/traefik.yaml                640   root"
    "traefik-dynamic.yaml     traefik/dynamic.yaml                600   root"
    "traefik-internal.yaml    traefik/internal.yaml               640   root"
    "traefik-docker-fix.yaml  traefik/docker-fix.yaml             640   root"
    "traefik-lan-docker.yaml  traefik/lan-docker.yaml             640   root"
    "crowdsec-acquis.yaml     crowdsec/acquis.yaml                640   app"
)

fail() { printf '\nERROR: %s\n\n' "$*" >&2; exit 1; }

while [ $# -gt 0 ]; do
    case "$1" in
        --render-only)
            [ $# -ge 2 ] || fail "--render-only needs a directory."
            RENDER_ONLY="$2"
            shift
            ;;
        -h|--help)
            sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'
            exit 0
            ;;
        *)
            fail "unknown option: $1 (try --help)"
            ;;
    esac
    shift
done

[ -f "$ENV_FILE" ] || fail "$ENV_FILE not found in $(pwd)."

# Read one value from the env file without sourcing it: it holds passwords
# containing characters a shell would try to interpret. Never returns non-zero.
read_env() {
    local line val
    line=$(grep -E "^$1=" "$ENV_FILE" 2>/dev/null | tail -n1 || true)
    [ -n "$line" ] || { printf ''; return 0; }
    val=${line#*=}
    val=${val%%[[:space:]]#*}                          # drop a trailing "  # comment"
    val=${val%$'\r'}                                   # drop CR from CRLF files
    val="${val#"${val%%[![:space:]]*}"}"               # trim leading whitespace
    val="${val%"${val##*[![:space:]]}"}"               # trim trailing whitespace
    val=${val#\"}; val=${val%\"}                       # drop surrounding quotes
    printf '%s' "$val"
}

DNS_ZONE=$(read_env CLOUDFLARE_DNS_ZONE)
DOCKER_HOST_IP=$(read_env LOCAL_DOCKER_IP)
DOCKER_GATEWAY=$(read_env DOCKER_GATEWAY)
LAPI_KEY=$(read_env CROWDSEC_LAPI_KEY)
FOLDER_FOR_DATA=$(read_env FOLDER_FOR_DATA)
PUID=$(read_env PUID)
PGID=$(read_env PGID)

ipv4='^([0-9]{1,3}\.){3}[0-9]{1,3}$'
[[ "$DNS_ZONE" =~ ^[A-Za-z0-9]([A-Za-z0-9.-]*[A-Za-z0-9])?$ ]] \
    || fail "CLOUDFLARE_DNS_ZONE in $ENV_FILE is missing or not a domain name: '$DNS_ZONE'"
[[ "$DOCKER_HOST_IP" =~ $ipv4 ]] \
    || fail "LOCAL_DOCKER_IP in $ENV_FILE is missing or not an IPv4 address: '$DOCKER_HOST_IP'"
[[ "$DOCKER_GATEWAY" =~ $ipv4 ]] \
    || fail "DOCKER_GATEWAY in $ENV_FILE is missing or not an IPv4 address: '$DOCKER_GATEWAY'"

if [ -z "$LAPI_KEY" ] || [[ "$LAPI_KEY" == *GENERATE_* || "$LAPI_KEY" == *YOUR_* ]]; then
    if [ -n "$RENDER_ONLY" ]; then
        LAPI_KEY="render-only-placeholder-not-a-real-key"
    else
        fail "CROWDSEC_LAPI_KEY is not set in $ENV_FILE.
       Refusing to install dynamic.yaml without it: the CrowdSec bouncer could
       not authenticate against the LAPI, and traefik-bouncer guards every router.
       Run ./rotate-crowdsec-key.sh to mint a key and populate $ENV_FILE."
    fi
fi

# Escape a value for the replacement side of sed's s|||.
sed_escape() { printf '%s' "$1" | sed -e 's/[\\&|]/\\&/g'; }

render() {
    sed -e "s|__DNS_ZONE__|$(sed_escape "$DNS_ZONE")|g" \
        -e "s|__DOCKER_HOST_IP__|$(sed_escape "$DOCKER_HOST_IP")|g" \
        -e "s|__DOCKER_GATEWAY__|$(sed_escape "$DOCKER_GATEWAY")|g" \
        -e "s|__CROWDSEC_LAPI_KEY__|$(sed_escape "$LAPI_KEY")|g" \
        "$1"
}

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
chmod 700 "$WORK"

# Render everything first, so a bad file aborts before anything is installed.
for entry in "${FILES[@]}"; do
    read -r src dst _mode _owner <<<"$entry"
    [ -f "$src" ] || fail "$src not found in $(pwd)."
    mkdir -p "$WORK/$(dirname "$dst")"
    render "$src" > "$WORK/$dst"
    if leftover=$(grep -noE '__[A-Z][A-Z0-9_]*__' "$WORK/$dst" | head -n 3) && [ -n "$leftover" ]; then
        fail "unresolved placeholder(s) in $src after rendering:
$leftover"
    fi
done

if [ -n "$RENDER_ONLY" ]; then
    mkdir -p "$RENDER_ONLY"
    cp -R "$WORK"/. "$RENDER_ONLY"/
    echo "Rendered ${#FILES[@]} files into $RENDER_ONLY (nothing installed)."
    exit 0
fi

[ -n "$FOLDER_FOR_DATA" ] || fail "FOLDER_FOR_DATA is not set in $ENV_FILE."
[[ "$PUID" =~ ^[0-9]+$ && "$PGID" =~ ^[0-9]+$ ]] || fail "PUID / PGID are not set in $ENV_FILE."

SUDO=""
[ "$(id -u)" -eq 0 ] || SUDO="sudo"

echo "Installing Traefik and CrowdSec configuration into $FOLDER_FOR_DATA ..."
stamp=$(date +%Y%m%d-%H%M%S)
managed=()

for entry in "${FILES[@]}"; do
    read -r src dst mode owner <<<"$entry"
    live="$FOLDER_FOR_DATA/$dst"
    managed+=("$(basename "$dst")")

    case "$owner" in
        root) own="0:0" ;;
        app)  own="$PUID:$PGID" ;;
        *)    fail "bad owner '$owner' for $src" ;;
    esac

    $SUDO mkdir -p "$(dirname "$live")"

    if $SUDO test -f "$live"; then
        if $SUDO cmp -s "$WORK/$dst" "$live"; then
            # Same content: still re-assert mode and owner, which the old
            # recursive chmod in restart.sh used to loosen.
            $SUDO chown "$own" "$live"
            $SUDO chmod "$mode" "$live"
            echo "   - $(basename "$dst"): unchanged"
            continue
        fi
        # Keep the differing live copy. Traefik only loads *.yaml / *.yml /
        # *.toml from its directory, so the .bak.<timestamp> name is inert.
        $SUDO cp -a "$live" "$live.bak.$stamp"
        $SUDO chmod go-rwx "$live.bak.$stamp"
        echo "   - $(basename "$dst"): differed from the repo; live copy saved as $(basename "$live").bak.$stamp"
    else
        echo "   - $(basename "$dst"): installed"
    fi

    $SUDO install -m "$mode" -o "${own%%:*}" -g "${own##*:}" "$WORK/$dst" "$live"
done

# Anything else Traefik is loading from that directory is configuration that
# exists only on this host: this repository cannot rebuild it.
untracked=()
while IFS= read -r path; do
    name=$(basename "$path")
    keep=1
    for m in "${managed[@]}"; do [ "$name" = "$m" ] && keep=0; done
    [ "$keep" -eq 1 ] && untracked+=("$name")
done < <($SUDO find "$FOLDER_FOR_DATA/traefik" -maxdepth 1 -type f \( -name '*.yaml' -o -name '*.yml' -o -name '*.toml' \) 2>/dev/null | sort)

if [ ${#untracked[@]} -ne 0 ]; then
    echo
    echo "NOTE: Traefik is also loading files that are not in this repository:"
    printf '   - %s\n' "${untracked[@]}"
    echo "      They are left untouched, but a rebuild from the repository would"
    echo "      lose them. Commit them here (and add them to FILES in this script)."
fi

echo "Done."
