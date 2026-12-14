#!/usr/bin/bash

# This script will extract all of the API Keys configured in the *ARR Media Library Managers
# You need to install 'yq' and 'xmllint' packages to parse configuration files
#
#     ./get-apikeys.sh          # show which keys exist, masked
#     ./get-apikeys.sh --show   # print the keys in full (to copy into .env)
#
# Masked by default: this output has been pasted into a file and committed to
# this public repository before. Use --show only in a terminal you will not
# copy from wholesale.

SHOW=0
case "${1:-}" in
    --show)    SHOW=1 ;;
    -h|--help) sed -n '3,11p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    "")        ;;
    *)         echo "Unknown option: $1 (try --help)" >&2; exit 1 ;;
esac

ENV_FILE="$(dirname "$0")/.env"

# Read one value from .env without sourcing or exporting the whole file. The
# old "export $(grep ... | xargs)" split values on spaces (SERVER_COUNTRIES=United
# States became two words) and exported every secret into this shell.
read_env() {
    local line val
    [ -f "$ENV_FILE" ] || { printf ''; return 0; }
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

FOLDER_FOR_YAMLS="${FOLDER_FOR_YAMLS:-$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/}"
FOLDER_FOR_DATA="${FOLDER_FOR_DATA:-$(read_env FOLDER_FOR_DATA)}"
FOLDER_FOR_DATA="${FOLDER_FOR_DATA:-/shared/media/data}"
# Whisparr's /config is mounted from WHISPARR_CONFIG_DIR, not from FOLDER_FOR_DATA
# (see docker-compose.yaml), so the old $FOLDER_FOR_DATA/whisparr path found nothing.
WHISPARR_CONFIG_DIR="${WHISPARR_CONFIG_DIR:-$(read_env WHISPARR_CONFIG_DIR)}"
WHISPARR_CONFIG_DIR="${WHISPARR_CONFIG_DIR:-/opt/appdata/whisparr}"

# Docker host IP address: LOCAL_DOCKER_IP from .env, else auto-detect
DOCKER_HOST_IP=$(read_env LOCAL_DOCKER_IP)
if [ -z "$DOCKER_HOST_IP" ]; then
    DOCKER_HOST_IP=$(ip a | grep -oP '(?<=inet\s)\d+(\.\d+){3}' | grep '^192\.' | head -n1)
fi
# Fallback to hostname method if grep fails
if [ -z "$DOCKER_HOST_IP" ]; then
    DOCKER_HOST_IP=$(hostname -I | awk '{print $1}')
fi

# Print a key in full with --show, otherwise its first four characters and length.
mask() {
    if [ -z "$1" ]; then
        printf '(not found)'
    elif [ "$SHOW" -eq 1 ]; then
        printf '%s' "$1"
    else
        printf '%s…  (%s characters; --show to print)' "${1:0:4}" "${#1}"
    fi
}

xml_key() { xmllint --xpath "string(//Config/ApiKey)" "$1" 2>/dev/null; }

BAZARR_FILE="$FOLDER_FOR_DATA/bazarr/config/config.yaml"
LIDARR_FILE="$FOLDER_FOR_DATA/lidarr/config.xml"
MYLAR_FILE="$FOLDER_FOR_DATA/mylar/mylar/config.ini"
PROWLARR_FILE="$FOLDER_FOR_DATA/prowlarr/config.xml"
RADARR_FILE="$FOLDER_FOR_DATA/radarr/config.xml"
READARR_FILE="$FOLDER_FOR_DATA/readarr/config.xml"
SONARR_FILE="$FOLDER_FOR_DATA/sonarr/config.xml"
WHISPARR_FILE="$WHISPARR_CONFIG_DIR/config.xml"

BAZARR_KEY=$(yq -r '.auth.apikey' "$BAZARR_FILE" 2>/dev/null)
[ "$BAZARR_KEY" = "null" ] && BAZARR_KEY=""
LIDARR_KEY=$(xml_key "$LIDARR_FILE")
MYLAR_KEY=$(grep '^api_key' "$MYLAR_FILE" 2>/dev/null | sed -E 's/.*=\s*//')
PROWLARR_KEY=$(xml_key "$PROWLARR_FILE")
RADARR_KEY=$(xml_key "$RADARR_FILE")
READARR_KEY=$(xml_key "$READARR_FILE")
SONARR_KEY=$(xml_key "$SONARR_FILE")
WHISPARR_KEY=$(xml_key "$WHISPARR_FILE")

# cd $FOLDER_FOR_YAMLS
echo 
echo Extracting all current API Keys...
echo 

echo "Bazarr   API Key:  $(mask "$BAZARR_KEY")   located in $BAZARR_FILE"
echo "Lidarr   API Key:  $(mask "$LIDARR_KEY")   located in $LIDARR_FILE"
echo "Mylar    API Key:  $(mask "$MYLAR_KEY")   located in $MYLAR_FILE"
echo "Prowlarr API Key:  $(mask "$PROWLARR_KEY")   located in $PROWLARR_FILE"
echo "Radarr   API Key:  $(mask "$RADARR_KEY")   located in $RADARR_FILE"
echo "Readarr  API Key:  $(mask "$READARR_KEY")   located in $READARR_FILE"
echo "Sonarr   API Key:  $(mask "$SONARR_KEY")   located in $SONARR_FILE"
echo "Whisparr API Key:  $(mask "$WHISPARR_KEY")   located in $WHISPARR_FILE"

if [ "$SHOW" -ne 1 ]; then
    echo
    echo "Keys are masked. Re-run with --show to print them in the .env formats below."
    echo
    exit 0
fi

echo
echo "==================================================================="
echo "MediaStack .env format (Unpackerr / Playarr):"
echo "==================================================================="
echo

echo "UNPACKERR_BAZARR_API_KEY=$BAZARR_KEY"
echo "UNPACKERR_LIDARR_API_KEY=$LIDARR_KEY"
echo "UNPACKERR_MYLAR_API_KEY=$MYLAR_KEY"
echo "UNPACKERR_PROWLARR_API_KEY=$PROWLARR_KEY"
echo "UNPACKERR_RADARR_API_KEY=$RADARR_KEY"
echo "UNPACKERR_READARR_API_KEY=$READARR_KEY"
echo "UNPACKERR_SONARR_API_KEY=$SONARR_KEY"
echo "UNPACKERR_WHISPARR_API_KEY=$WHISPARR_KEY"

echo
echo "==================================================================="
echo "HOMEPAGE Environment Variable Format (Copy to Homepage .env):"
echo "==================================================================="
echo

echo "HOMEPAGE_VAR_BAZARR_API_KEY=$BAZARR_KEY"
echo "HOMEPAGE_VAR_LIDARR_API_KEY=$LIDARR_KEY"
echo "HOMEPAGE_VAR_MYLAR_API_KEY=$MYLAR_KEY"
echo "HOMEPAGE_VAR_PROWLARR_API_KEY=$PROWLARR_KEY"
echo "HOMEPAGE_VAR_RADARR_API_KEY=$RADARR_KEY"
echo "HOMEPAGE_VAR_READARR_API_KEY=$READARR_KEY"
echo "HOMEPAGE_VAR_SONARR_API_KEY=$SONARR_KEY"
echo "HOMEPAGE_VAR_WHISPARR_API_KEY=$WHISPARR_KEY"

echo
echo "# Service URLs (Docker host IP: $DOCKER_HOST_IP)"
echo "# These direct ports listen on APP_BIND_IP (loopback by default). A Homepage"
echo "# on another host needs APP_BIND_IP set to this host's LAN address."
echo "HOMEPAGE_VAR_BAZARR_URL=http://$DOCKER_HOST_IP:6767"
echo "HOMEPAGE_VAR_LIDARR_URL=http://$DOCKER_HOST_IP:8686"
echo "HOMEPAGE_VAR_MYLAR_URL=http://$DOCKER_HOST_IP:8090"
echo "HOMEPAGE_VAR_PROWLARR_URL=http://$DOCKER_HOST_IP:9696"
echo "HOMEPAGE_VAR_RADARR_URL=http://$DOCKER_HOST_IP:7878"
echo "HOMEPAGE_VAR_READARR_URL=http://$DOCKER_HOST_IP:8787"
echo "HOMEPAGE_VAR_SONARR_URL=http://$DOCKER_HOST_IP:8989"
echo "HOMEPAGE_VAR_WHISPARR_URL=http://$DOCKER_HOST_IP:6969"

echo
echo "==================================================================="
