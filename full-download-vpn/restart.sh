#!/usr/bin/bash
set -e

# ==============================================================================
# Configuration
# ==============================================================================
FOLDER_FOR_YAMLS="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )/"
ENV_FILE=".env"
SYNC_INDEXERS=0
ROLLING=0
FIX_PERMISSIONS=0
ALLOW_DOWNGRADE=0

# ------------------------------------------------------------------------------
# Arguments
# ------------------------------------------------------------------------------
while [ $# -gt 0 ]; do
    case "$1" in
        --sync-indexers)
            # Import Jackett indexers into Whisparr after the stack is verified.
            # Opt-in: this is a one-shot administrative action, not something a
            # restart should do on its own. Credentials come from .env, never
            # from this file -- the repository is public.
            SYNC_INDEXERS=1
            ;;
        --rolling)
            # Skip the stop-and-remove step: "docker compose up -d" then only
            # recreates containers whose image or configuration changed, so
            # Traefik and Authentik stay up when nothing about them changed.
            ROLLING=1
            ;;
        --fix-permissions)
            # One-off repair of ownership and modes across the data and media
            # trees. Not done on every run any more; see create_directories().
            FIX_PERMISSIONS=1
            ;;
        --allow-downgrade)
            # Proceed even if a pinned image is older than the one running.
            # See check_image_downgrades().
            ALLOW_DOWNGRADE=1
            ;;
        -h|--help)
            echo "Usage: $0 [--rolling] [--fix-permissions] [--allow-downgrade] [--sync-indexers]"
            echo "  --rolling           do not stop the stack first; recreate only what changed"
            echo "  --fix-permissions   recursively reset ownership and modes on the data and media folders"
            echo "  --allow-downgrade   continue even when a pinned image is older than the one running"
            echo "  --sync-indexers     after restarting, run ./sync-jackett-to-whisparr.sh --xxx-only"
            exit 0
            ;;
        *)
            echo "Unknown option: $1 (try --help)" >&2
            exit 1
            ;;
    esac
    shift
done

# ==============================================================================
# Functions
# ==============================================================================

check_env() {
    cd "$FOLDER_FOR_YAMLS"
    if [ ! -f "$ENV_FILE" ]; then
        echo "❌ Error: .env file not found in $(pwd)"
        echo "Please update the FOLDER_FOR_YAMLS=/docker location inside the restart.sh script"
        exit 1
    fi
}

# Read one value from .env without sourcing it: .env holds passwords containing
# characters a shell would try to interpret. Must never return non-zero - under
# "set -e" a failing command substitution aborts the whole script.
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

load_vars() {
    # Read values from .env and clean them
    FOLDER_FOR_MEDIA=$(read_env FOLDER_FOR_MEDIA)
    FOLDER_FOR_DATA=$(read_env FOLDER_FOR_DATA)
    PUID=$(read_env PUID)
    PGID=$(read_env PGID)

    # Host paths that live outside FOLDER_FOR_DATA. The defaults here must
    # match the ${VAR:-default} fallbacks in docker-compose.yaml.
    TRAEFIK_ACME_DIR=$(read_env TRAEFIK_ACME_DIR)
    JELLYFIN_CONFIG_DIR=$(read_env JELLYFIN_CONFIG_DIR)
    JELLYFIN_LEGACY_DATA_DIR=$(read_env JELLYFIN_LEGACY_DATA_DIR)
    QBITTORRENT_CONFIG_DIR=$(read_env QBITTORRENT_CONFIG_DIR)
    WHISPARR_CONFIG_DIR=$(read_env WHISPARR_CONFIG_DIR)
    : "${TRAEFIK_ACME_DIR:=/opt/traefik/letsencrypt}"
    : "${JELLYFIN_CONFIG_DIR:=/opt/jellyfin/config}"
    : "${JELLYFIN_LEGACY_DATA_DIR:=/shared/media/data/jellyfin}"
    : "${QBITTORRENT_CONFIG_DIR:=/opt/qbittorrent/config}"
    : "${WHISPARR_CONFIG_DIR:=/opt/appdata/whisparr}"

    echo && echo "✅ Found the following variables / values in your $ENV_FILE file:"
    echo "   - FOLDER_FOR_MEDIA=$FOLDER_FOR_MEDIA"
    echo "   - FOLDER_FOR_DATA=$FOLDER_FOR_DATA"
    echo "   - PUID=$PUID"
    echo "   - PGID=$PGID"

    # Validate required vars
    MISSING_VARS=()
    [ -z "$FOLDER_FOR_MEDIA" ] && MISSING_VARS+=("FOLDER_FOR_MEDIA")
    [ -z "$FOLDER_FOR_DATA" ]  && MISSING_VARS+=("FOLDER_FOR_DATA")
    [ -z "$PUID" ] && MISSING_VARS+=("PUID")
    [ -z "$PGID" ] && MISSING_VARS+=("PGID")

    if [ ${#MISSING_VARS[@]} -ne 0 ]; then
        echo "❌ Error: The following required variables are missing or empty in $ENV_FILE:"
        for var in "${MISSING_VARS[@]}"; do
            echo "   - $var"
        done
        exit 1
    fi
}

# ensure_dir <path> <mode>
#
# Create a directory if it is missing, and set owner and mode ONLY on what this
# call created (the topmost new directory and everything under it). Directories
# that already exist are never touched, so an existing deployment's ownership
# and modes are left exactly as they are.
#
# Never fails the run: chown/chmod are refused on NFS exported with root_squash
# ("Operation not permitted" even as root), and under "set -e" that non-zero
# exit used to abort the entire script before copy_configs() ran.
ensure_dir() {
    local path="$1" mode="$2" first="$1" parent

    [ -d "$path" ] && return 0

    # Topmost ancestor that does not exist yet: everything below it is new.
    while parent=$(dirname "$first"); [ "$parent" != "$first" ] && [ ! -d "$parent" ]; do
        first="$parent"
    done

    sudo -E mkdir -p "$path"
    sudo chown -R "$PUID:$PGID" "$first" 2>/dev/null \
        || echo "     WARNING: could not chown $first - continuing."
    sudo chmod -R "$mode" "$first" 2>/dev/null \
        || echo "     WARNING: could not chmod $first - continuing."
    CREATED_DIRS=$((CREATED_DIRS + 1))
}

create_directories() {
    echo 
    echo "Creating folders and setting permissions..."
    echo 
    cd "$FOLDER_FOR_YAMLS"

    local dir
    CREATED_DIRS=0

    # Data Directories. 2770: the service account and its group only. These
    # hold application databases, API keys, the tailnet node key and Authentik's
    # certificates; nothing outside the stack needs to read them.
    for dir in "$FOLDER_FOR_DATA"/{authentik/{certs,media,templates},bazarr,chromium,crowdsec/data,ddns-updater,filebot,gluetun,grafana,heimdall,homarr/{configs,data,icons},homepage,huntarr,jellyfin,jellyseerr,lazylibrarian,lidarr,logs/{unpackerr,traefik},mylar,open-webui,plex,portainer,postgresql,prometheus,prometheus-config,prowlarr,qbittorrent,radarr,readarr,sabnzbd,sonarr,tailscale,tdarr/{server,configs,logs},tdarr-node,traefik,traefik-certs-dumper,unpackerr,valkey,whisparr}; do
        ensure_dir "$dir" 2770
    done

    # Host paths outside FOLDER_FOR_DATA (see load_vars). Docker would create
    # a missing bind-mount source itself, but as root, which the applications
    # running as PUID then cannot write to.
    for dir in "$JELLYFIN_CONFIG_DIR" "$QBITTORRENT_CONFIG_DIR" "$WHISPARR_CONFIG_DIR"; do
        ensure_dir "$dir" 2770
    done

    # Media Directories. 2775: media is routinely shared with other hosts.
    for dir in "$FOLDER_FOR_MEDIA"/media/{anime,audio,books,comics,movies,music,photos,tv,xxx} \
               "$FOLDER_FOR_MEDIA"/usenet/{anime,audio,books,comics,complete,console,incomplete,movies,music,prowlarr,software,tv,xxx} \
               "$FOLDER_FOR_MEDIA"/torrents/{anime,audio,books,comics,complete,console,incomplete,movies,music,prowlarr,software,tv,xxx} \
               "$FOLDER_FOR_MEDIA"/watch \
               "$FOLDER_FOR_MEDIA"/filebot/{input,output}; do
        ensure_dir "$dir" 2775
    done

    echo "   - $CREATED_DIRS new folder(s) created; existing folders left as they are."

    # Permissions.
    #
    # This used to run "chmod -R 2775" and "chown -R" over both trees on every
    # restart. That made every file under the data folder - databases, keys,
    # certificates - world-readable and executable, and reset it again each
    # time. It is now an explicit, one-off repair: ./restart.sh --fix-permissions
    if [ "$FIX_PERMISSIONS" -eq 1 ]; then
        fix_permissions
    fi

    echo
    echo "   Back up these locations; together they are the stack's state:"
    echo "     - $FOLDER_FOR_DATA"
    for dir in "$TRAEFIK_ACME_DIR" "$JELLYFIN_CONFIG_DIR" "$JELLYFIN_LEGACY_DATA_DIR" "$QBITTORRENT_CONFIG_DIR" "$WHISPARR_CONFIG_DIR"; do
        case "$dir" in
            "$FOLDER_FOR_DATA"/*) ;;                    # already covered
            *) echo "     - $dir" ;;
        esac
    done
    echo "     - the 'postgres-data' Docker volume (Authentik and Guacamole databases)"
}

fix_permissions() {
    # A recursive chmod/chown across the media tree fails on NFS exported with
    # root_squash - "Operation not permitted" even as root. Apply per path,
    # skip network filesystems whose ownership is server-side, and never let a
    # permission failure kill the run.
    #
    # "X" sets the execute bit on directories (and on files that already have
    # one) only, unlike the old blanket 2775 that made every file executable.
    local target fstype perms
    for target in "$FOLDER_FOR_MEDIA" "$FOLDER_FOR_DATA"; do
        [ -d "$target" ] || continue
        fstype=$(stat -f -c %T "$target" 2>/dev/null || echo unknown)

        case "$fstype" in
            nfs*|cifs|smb*|fuseblk|9p)
                echo "   - $target is on $fstype - skipping recursive chown/chmod (ownership is server-side)."
                continue
                ;;
        esac

        if [ "$target" = "$FOLDER_FOR_DATA" ]; then
            perms="u=rwX,g=rwX,o="        # application state: no access for others
        else
            perms="u=rwX,g=rwX,o=rX"      # media: readable by others
        fi

        echo "   - Resetting ownership and permissions on $target ($fstype, $perms)..."
        sudo -E chown -R "$PUID:$PGID" "$target" 2>/dev/null \
            || echo "     WARNING: some paths under $target could not be chown'ed - continuing."
        sudo -E chmod -R "$perms" "$target" 2>/dev/null \
            || echo "     WARNING: some paths under $target could not be chmod'ed - continuing."
        # Keep new files in the service group.
        sudo -E find "$target" -type d -exec chmod g+s {} + 2>/dev/null \
            || echo "     WARNING: could not set the setgid bit on some folders under $target - continuing."
    done
}

ensure_generated_secrets() {
    # Variables the compose file requires that have no sensible default and must
    # never be committed. Generated once and written into .env, so a fresh clone
    # or a "git pull" that introduces a new secret does not hard-fail
    # "docker compose config" on an unset ${VAR:?err}.
    echo
    echo "Checking generated secrets in $ENV_FILE..."

    local var placeholder="GENERATE_YOUR_OWN_SECRET_KEY_HERE" current value oidc_generated=0

    # Both are required by the open-webui service. (HOMARR_NEXTAUTH_SECRET used
    # to be generated here, but nothing in docker-compose.yaml reads it.)
    for var in OPENWEBUI_SECRET_KEY OPENWEBUI_OIDC_SECRET; do
        current=$(read_env "$var")

        if [ -z "$current" ] || [ "$current" = "$placeholder" ]; then
            case "$var" in
                OPENWEBUI_OIDC_SECRET)
                    value=$(openssl rand -hex 32 2>/dev/null || head -c 32 /dev/urandom | od -An -tx1 | tr -d ' \n')
                    oidc_generated=1
                    ;;
                *)
                    value=$(openssl rand -base64 24 2>/dev/null || head -c 24 /dev/urandom | base64)
                    ;;
            esac
            # Drop any empty or placeholder line so we never end up with duplicates.
            sudo sed -i "/^${var}=$/d;/^${var}=${placeholder}\$/d" "$ENV_FILE"
            printf '%s=%s\n' "$var" "$value" | sudo tee -a "$ENV_FILE" > /dev/null
            echo "   - $var: generated"
        else
            echo "   - $var: present"
        fi
    done

    if [ "$oidc_generated" -eq 1 ]; then
        echo
        echo "   OPENWEBUI_OIDC_SECRET is new. Authentik must be given the same value"
        echo "   before the Authentik button in Open WebUI works: see fix-openwebui-oidc.py."
    fi
}

secure_env_file() {
    # .env holds every credential the stack has. It used to be made
    # world-readable (664) and handed to the service account on each run.
    # Owner-only, owned by whoever runs this script (compose must read it).
    echo
    echo "Restricting $ENV_FILE to its owner..."
    sudo chown "$(id -u):$(id -g)" "$ENV_FILE"
    sudo chmod 600 "$ENV_FILE"

    # Backups written by fixit.sh and rotate-crowdsec-key.sh hold the same secrets.
    local backup
    for backup in "$ENV_FILE".bak*; do
        [ -f "$backup" ] || continue
        sudo chmod 600 "$backup"
    done
    echo "   - $ENV_FILE permissions: $(stat -c '%a' "$ENV_FILE") (must be 600)"
}

warn_published_secrets() {
    # Values that were once committed to this public repository are known to
    # the world. Warn while .env still uses any of them; never block a restart.
    if [ -x "$FOLDER_FOR_YAMLS"check-leaked-secrets.sh ]; then
        "$FOLDER_FOR_YAMLS"check-leaked-secrets.sh --quiet-if-clean || true
    fi
}

warn_bind_address() {
    # The direct application ports moved from all interfaces to APP_BIND_IP,
    # which defaults to loopback. Say so once per run while it is unset, so a
    # dashboard on another host that suddenly cannot reach Sonarr is not a mystery.
    if [ -z "$(read_env APP_BIND_IP)" ]; then
        echo
        echo "NOTE: APP_BIND_IP is not set in $ENV_FILE, so the direct application ports"
        echo "      (the *arr apps, qBittorrent, SABnzbd, Authentik :6080, the status page ...)"
        echo "      listen on 127.0.0.1 only. Traefik is unaffected. If something on the LAN"
        echo "      uses those ports directly, set APP_BIND_IP to this host's LAN address."
    fi
}

migrate_legacy_layout() {
    local dst="$FOLDER_FOR_DATA/prometheus-config/prometheus.yml"
    local src="$FOLDER_FOR_DATA/prometheus/prometheus.yml"

    sudo mkdir -p "$FOLDER_FOR_DATA"/prometheus-config

    # Docker silently creates an empty DIRECTORY when a bind-mount source file is
    # missing, and every later start then dies with "not a directory: Are you
    # trying to mount a directory onto a file". Clear the placeholder so the
    # migration below can put the real file in its place. rmdir refuses to touch
    # a non-empty directory, so this cannot eat real data.
    if [ -d "$dst" ]; then
        echo
        echo "Removing Docker's empty placeholder directory at $dst..."
        if ! sudo rmdir "$dst" 2>/dev/null; then
            echo
            echo "❌ Error: $dst is a directory and is NOT empty."
            echo "   Inspect it by hand - something other than Docker created it:"
            echo "     ls -la '$dst'"
            echo
            exit 1
        fi
    fi

    # prometheus.yml used to be mounted from inside the TSDB data directory, which
    # meant clearing a corrupt write-ahead log also deleted the configuration.
    # Move it out once; safe to re-run.
    if [ -f "$src" ] && [ ! -e "$dst" ]; then
        echo
        echo "Migrating prometheus.yml out of the TSDB data directory..."
        sudo mv "$src" "$dst"
        sudo chown "$PUID:$PGID" "$dst"
        echo "   - moved to $dst"
    fi

    # Neither location has it: seed a minimal working config rather than letting
    # Docker recreate the placeholder directory and fail the same way next run.
    if [ ! -e "$dst" ]; then
        echo
        echo "No prometheus.yml found in either location - writing a minimal default..."
        sudo tee "$dst" > /dev/null <<'PROMCFG'
global:
  scrape_interval: 30s
  evaluation_interval: 30s

scrape_configs:
  - job_name: prometheus
    static_configs:
      - targets: ['localhost:9090']

  - job_name: traefik
    static_configs:
      - targets: ['traefik:8082']

  - job_name: unpackerr
    static_configs:
      - targets: ['unpackerr:5656']
PROMCFG
        sudo chown "$PUID:$PGID" "$dst"
        echo "   - wrote a default $dst (review and extend it)"
    fi
}

validate_docker_compose() {
    echo 
    echo "Validating Docker Compose configuration..."
    echo 
    if ! docker compose config > /dev/null; then
        echo 
        echo "Docker Compose configuration is invalid or missing required variables..."
        echo 
        exit 1
    fi
}

copy_configs() {
    echo 
    echo "Moving configuration files into application folders..."
    echo 
    # The repository's own files: readable, and no longer handed to the service
    # account. These scripts are run as root; a file root executes should not be
    # writable by the unprivileged user the containers run as.
    sudo chmod 644                *yaml

    # Create acme.json if missing and set strict permissions.
    # Traefik refuses to load an acme.json looser than 600 and silently drops
    # the letsencrypt resolver ("ACME resolve is skipped"), so every route falls
    # back to the self-signed certificate.
    #
    # This guards the directory Traefik actually mounts as /letsencrypt
    # (TRAEFIK_ACME_DIR). It used to guard $FOLDER_FOR_DATA/traefik/letsencrypt,
    # a file nothing reads.
    sudo mkdir -p                 "$TRAEFIK_ACME_DIR"
    sudo touch                    "$TRAEFIK_ACME_DIR"/acme.json
    sudo chown 0:0                "$TRAEFIK_ACME_DIR"/acme.json
    sudo chmod 600                "$TRAEFIK_ACME_DIR"/acme.json
    echo "   - acme.json permissions: $(sudo stat -c '%a' "$TRAEFIK_ACME_DIR"/acme.json) (must be 600)"

    # Render and install every Traefik and CrowdSec file.
    #
    # These overwrite the live files, so anything edited in place under
    # $FOLDER_FOR_DATA is replaced on the next run. The installer keeps a
    # timestamped backup whenever the live file has diverged, so an uncommitted
    # hand edit is recoverable instead of silently destroyed. It also fills in
    # the placeholders (domain, host address, bridge gateway, CrowdSec key) and
    # refuses to install a file that still contains one.
    "$FOLDER_FOR_YAMLS"install-traefik-config.sh
}

check_image_downgrades() {
    # Images are pinned in docker-compose.yaml now, so the file can ask for a
    # version OLDER than the one a service is already running - for instance
    # when the pins were written before the last time ":latest" was pulled on
    # this host. Most of these applications migrate their database forwards on
    # start and refuse to open a newer database with older code, so replacing
    # a newer image with an older one can leave a service unable to start.
    #
    # Runs after the pull and before anything is stopped. Compares the build
    # date of each running container's image with the image the file asks for.
    echo
    echo "Checking that no service would be moved to an older image..."

    local map svc want cid have_id want_id have_built want_built suspects=()

    map=$(docker compose config --format json 2>/dev/null | python3 -c 'import json, sys
for name, svc in json.load(sys.stdin)["services"].items():
    print(name, svc.get("image", ""), sep="\t")' 2>/dev/null) || map=""

    if [ -z "$map" ]; then
        echo "   - could not read the service list (needs python3) - skipping this check."
        return 0
    fi

    while IFS=$'\t' read -r svc want; do
        [ -n "$want" ] || continue
        cid=$(docker compose ps -aq "$svc" 2>/dev/null | head -n1)
        [ -n "$cid" ] || continue                                              # not deployed yet
        have_id=$(docker inspect -f '{{.Image}}' "$cid" 2>/dev/null) || continue
        want_id=$(docker image inspect -f '{{.Id}}' "$want" 2>/dev/null) || continue   # not pulled: nothing to compare
        [ "$have_id" = "$want_id" ] && continue
        have_built=$(docker image inspect -f '{{.Created}}' "$have_id" 2>/dev/null | cut -c1-19) || continue
        want_built=$(docker image inspect -f '{{.Created}}' "$want_id" 2>/dev/null | cut -c1-19) || continue
        if [[ "$have_built" > "$want_built" ]]; then
            suspects+=("$svc: running an image built $have_built; the file asks for one built $want_built ($want)")
        fi
    done <<<"$map"

    if [ ${#suspects[@]} -eq 0 ]; then
        echo "   - none."
        return 0
    fi

    echo
    echo "These services are running a NEWER image than docker-compose.yaml pins:"
    printf '   - %s\n' "${suspects[@]}"
    echo
    if [ "$ALLOW_DOWNGRADE" -eq 1 ]; then
        echo "   --allow-downgrade given: continuing."
        return 0
    fi
    echo "   Nothing has been stopped. Either update the pin for each service above"
    echo "   to the version it is running (docker inspect <container> shows the image),"
    echo "   or re-run with --allow-downgrade if the older image is what you want"
    echo "   (a rebuild of the same application version is harmless)."
    echo
    exit 1
}

cleanup_containers() {
    echo 
    echo "Stopping and removing this stack's containers..."
    echo 
    # This project's containers only. This used to stop and remove EVERY
    # container on the host ("docker ps -aq"), which also took down - and never
    # brought back - containers that belong to other compose projects, such as
    # the Cloudflare tunnel and Dockhand.
    #
    # Volumes and networks are kept; "up -d --remove-orphans" in start_stack()
    # clears containers left behind by services that are no longer in the file.
    docker compose stop   || true
    docker compose rm -f  || true
}

check_port_conflicts() {
    echo
    echo "Checking for host port conflicts before starting the stack..."
    echo

    local ports conflicts=0 holder
    ports=$(docker compose config 2>/dev/null | sed -n 's/.*published: "\([0-9]\{1,5\}\)".*/\1/p' | sort -un)

    if [ -z "$ports" ]; then
        echo "WARNING: could not read published ports from 'docker compose config' - skipping check."
        return 0
    fi

    for port in $ports; do
        # Runs after cleanup_containers(), so any listener found here is foreign to this stack.
        # (With --rolling the stack's own listeners are docker-proxy, filtered out below.)
        holder=$(ss -tulpn 2>/dev/null | awk -v p=":${port}$" '$5 ~ p' | grep -v 'docker-proxy' | head -n1 || true)
        if [ -n "$holder" ]; then
            echo "Host port $port is already in use:"
            echo "     $holder"
            conflicts=1
        fi
    done

    if [ "$conflicts" -ne 0 ]; then
        echo
        echo "Free the ports listed above before starting."
        echo
        echo "   A conflict makes Docker fail with 'failed to bind host port', and gluetun"
        echo "   then reports the misleading 'default route not found: in N route(s)'"
        echo "   because its endpoint is torn down after the failed bind. Every container"
        echo "   using 'network_mode: service:gluetun' goes down with it."
        echo
        echo "   Common culprit: a natively-installed service competing with its own"
        echo "   container, e.g. plexmediaserver on port 32400. Mask it rather than"
        echo "   disable it: the package's postinst restarts a disabled unit on every"
        echo "   apt upgrade, which takes the port back from gluetun."
        echo "     systemctl stop plexmediaserver && systemctl mask plexmediaserver"
        echo
        exit 1
    fi

    echo "No host port conflicts detected."
}

start_stack() {
    echo 
    echo "Recreating all Docker containers, volumes, and networks..."
    echo 
    if ! docker compose up -d --remove-orphans; then
        echo "Command 'docker compose up -d' failed..."
        exit 1
    fi
}

verify_stack() {
    EXPECTED_SERVICES=$(docker compose config --services)
    FAILED=0
    for SERVICE in $EXPECTED_SERVICES; do
        STATUS=$(docker inspect --format='{{.State.Running}}' "$(docker compose ps -q $SERVICE)" 2>/dev/null || echo "false")
        if [[ "$STATUS" != "true" ]]; then
            echo "Docker container $SERVICE is not running..."
            FAILED=1
        fi
    done

    if [[ $FAILED -eq 0 ]]; then
        echo 
        echo "✅ All Docker containers are running... Pruning dangling images..."
        echo 
        # Dangling layers only. "prune -a" deleted every image without a running
        # container: the previous version of each service (so there was nothing
        # to roll back to) and the images of any other project that was stopped.
        sudo docker image prune -f
    else
        echo 
        echo "❌ One or more Docker services failed to start."
        echo 
        exit 1
    fi
}

# ==============================================================================
# Execution Flow
# ==============================================================================

check_env
load_vars
ensure_generated_secrets
secure_env_file
warn_published_secrets
warn_bind_address
validate_docker_compose

# ------------------------------------------------------------------------------
# PARALLEL EXECUTION START
# ------------------------------------------------------------------------------
echo 
echo "⬇️  Pulling new / updated Docker images in BACKGROUND..."
echo "    (File operations will continue concurrently)"
echo 

# Start pull in background and capture PID
# Redirect output to a temp file to keep the console clean
PULL_LOG=$(mktemp)
echo "    Logs will be saved to: $PULL_LOG"
sudo docker compose pull > "$PULL_LOG" 2>&1 &
PULL_PID=$!

# Run local file operations while network pull happens.
# (copy_configs waits until after check_image_downgrades below, so a run that
# is going to stop there has not already replaced the live configuration.)
create_directories
migrate_legacy_layout

echo 
echo "⏳ Waiting for Docker Pull (PID $PULL_PID) to complete..."
# Wait for pull to finish. The "||" matters: under "set -e" a bare "wait" that
# returns non-zero ends the script on the spot, so the failure report below
# never ran and the script simply stopped with no explanation.
PULL_EXIT_CODE=0
wait $PULL_PID || PULL_EXIT_CODE=$?

if [ $PULL_EXIT_CODE -ne 0 ]; then
    echo "❌ Error: Docker pull failed! Here is the error output:"
    echo "-----------------------------------------------------"
    cat "$PULL_LOG"
    echo "-----------------------------------------------------"
    echo "Checking network connectivity..."
    if ping -c 1 google.com &> /dev/null; then
        echo "✅ Internet connection seems UP."
    else
        echo "❌ Internet connection seems DOWN. Please check your network."
    fi
    echo "⚠️  Proceeding with restart anyway (existing images will be used)..."
else
    echo "✅ Docker pull completed successfully."
    rm -f "$PULL_LOG"
fi

# ------------------------------------------------------------------------------
# PARALLEL EXECUTION END
# ------------------------------------------------------------------------------

check_image_downgrades
copy_configs

# Now restart the stack
if [ "$ROLLING" -eq 1 ]; then
    echo
    echo "Rolling update: leaving running containers in place; only changed services are recreated."
else
    cleanup_containers
fi
check_port_conflicts
start_stack
verify_stack

if [ "$SYNC_INDEXERS" -eq 1 ]; then
    echo
    echo "Importing Jackett indexers into Whisparr..."
    echo
    "$FOLDER_FOR_YAMLS"sync-jackett-to-whisparr.sh --xxx-only
fi
