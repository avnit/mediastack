#!/usr/bin/bash
#
# rotate-crowdsec-key.sh — mint a fresh CrowdSec bouncer API key, store it in
# .env, deploy it into the live Traefik dynamic config, and revoke the old one.
#
# Run from the directory containing docker-compose.yaml and .env:
#     ./rotate-crowdsec-key.sh
#
# The key is never echoed and never written to the repository. The repo copy of
# traefik-dynamic.yaml carries the placeholder __CROWDSEC_LAPI_KEY__, which
# install-traefik-config.sh substitutes (here, and whenever restart.sh runs).
#
# Order matters: the new bouncer is registered and deployed BEFORE the old one
# is revoked, so there is no window where Traefik holds a key the LAPI rejects.
# traefik-bouncer@file guards most routers, so a bad key means refused requests.
#
set -euo pipefail

BOUNCER_PREFIX="traefik-bouncer"
NEW_BOUNCER="${BOUNCER_PREFIX}-$(date +%Y%m%d-%H%M%S)"
ENV_FILE=".env"

log()  { printf '\n==> %s\n' "$*"; }
fail() { printf '\nERROR: %s\n\n' "$*" >&2; exit 1; }

# ---- preflight ---------------------------------------------------------------
[ -f "$ENV_FILE" ]            || fail "$ENV_FILE not found. Run this from the compose directory."
[ -f traefik-dynamic.yaml ]   || fail "traefik-dynamic.yaml not found. Run this from the compose directory."
[ -x install-traefik-config.sh ] || fail "install-traefik-config.sh not found or not executable."
command -v curl >/dev/null    || fail "curl not in PATH."
command -v docker >/dev/null  || fail "docker not in PATH."

FOLDER_FOR_DATA=$(grep -E '^FOLDER_FOR_DATA=' "$ENV_FILE" | cut -d '=' -f2- | xargs | tr -d '\r')
[ -n "$FOLDER_FOR_DATA" ]     || fail "FOLDER_FOR_DATA is not set in $ENV_FILE."

LIVE_DYNAMIC="$FOLDER_FOR_DATA/traefik/dynamic.yaml"
[ -f "$LIVE_DYNAMIC" ]        || fail "$LIVE_DYNAMIC not found."

DNS_ZONE=$(grep -E '^CLOUDFLARE_DNS_ZONE=' "$ENV_FILE" | cut -d '=' -f2- | cut -d '#' -f1 | xargs | tr -d '\r')
HTTPS_PORT=$(grep -E '^REVERSE_PROXY_PORT_HTTPS=' "$ENV_FILE" | cut -d '=' -f2- | cut -d '#' -f1 | xargs | tr -d '\r')
[ -n "$DNS_ZONE" ]            || fail "CLOUDFLARE_DNS_ZONE is not set in $ENV_FILE."
HTTPS_PORT=${HTTPS_PORT:-443}

docker inspect crowdsec >/dev/null 2>&1 || fail "crowdsec container not found."
if ! docker exec crowdsec cscli lapi status >/dev/null 2>&1; then
    fail "crowdsec LAPI is not answering. Fix crowdsec before rotating its keys."
fi

log "Existing bouncers"
docker exec crowdsec cscli bouncers list

# ---- 1. register the new bouncer --------------------------------------------
log "Registering new bouncer: $NEW_BOUNCER"
NEW_KEY=$(docker exec crowdsec cscli bouncers add "$NEW_BOUNCER" --output raw 2>/dev/null | tr -d '\r\n')
[ -n "$NEW_KEY" ] || fail "cscli bouncers add returned no key."
printf '    registered (key length %s, not shown)\n' "${#NEW_KEY}"

# ---- 2. record it in .env ----------------------------------------------------
log "Writing CROWDSEC_LAPI_KEY into $ENV_FILE"
ENV_BACKUP="$ENV_FILE.bak-$(date +%Y%m%d-%H%M%S)"
cp -a "$ENV_FILE" "$ENV_BACKUP"
chmod 600 "$ENV_BACKUP"          # it holds every secret .env does
if grep -qE '^CROWDSEC_LAPI_KEY=' "$ENV_FILE"; then
    sed -i "s|^CROWDSEC_LAPI_KEY=.*|CROWDSEC_LAPI_KEY=${NEW_KEY}|" "$ENV_FILE"
else
    printf 'CROWDSEC_LAPI_KEY=%s\n' "$NEW_KEY" >> "$ENV_FILE"
fi
grep -qE "^CROWDSEC_LAPI_KEY=.+" "$ENV_FILE" || fail "failed to write CROWDSEC_LAPI_KEY to $ENV_FILE."

# ---- 3. deploy it into the live dynamic config -------------------------------
# The installer renders traefik-dynamic.yaml with the key now in .env, keeps the
# previous live file as dynamic.yaml.bak.<timestamp>, and refuses to install a
# file with an unresolved placeholder.
log "Installing key into $LIVE_DYNAMIC"
./install-traefik-config.sh
SUDO=""; [ "$(id -u)" -eq 0 ] || SUDO="sudo"     # dynamic.yaml is root-only (600)
$SUDO grep -qF "crowdsecLapiKey: ${NEW_KEY}" "$LIVE_DYNAMIC" 2>/dev/null \
    || fail "new key is not in $LIVE_DYNAMIC after installing. The old bouncers are
       still valid, so routing is unaffected; nothing has been revoked."

# Traefik watches the directory; give it a moment to reload.
log "Waiting for Traefik to reload"
sleep 8

# ---- 4. verify the NEW key works before revoking the old one -----------------
# Ask Traefik for auth.<zone> the way cloudflared does: from this host (which
# Traefik sees as the bridge gateway) with an X-Forwarded-For header. That
# makes the bouncer look the address up in the LAPI using the key just
# installed. 192.0.2.1 is a documentation address (RFC 5737): never a real
# client, never in a trusted range, never banned.
#
# A working key lets the request through to Authentik (2xx/3xx/4xx from the
# application). A key the LAPI rejects makes the bouncer answer 403; no answer
# at all means Traefik is not serving. Either way, stop before revoking.
#
# (This used to poll the unauthenticated API on :8080, which only showed that
# Traefik was running - and that port no longer exists: api.insecure is off.)
log "Verifying the new key through Traefik"
CODE=$(curl -sk -o /dev/null -m 15 -w '%{http_code}' \
            --resolve "auth.${DNS_ZONE}:${HTTPS_PORT}:127.0.0.1" \
            -H 'X-Forwarded-For: 192.0.2.1' \
            "https://auth.${DNS_ZONE}:${HTTPS_PORT}/" || true)
case "$CODE" in
    000|"")
        fail "Traefik did not answer on 127.0.0.1:${HTTPS_PORT}. The new key is deployed and
       the old bouncers are still valid, so routing should be unaffected.
       Investigate with: docker logs traefik --tail=40" ;;
    403)
        fail "Traefik answered 403 for a clean test address: the bouncer could not use
       the new key. The old bouncers have NOT been revoked. Investigate with:
       docker logs traefik --tail=40" ;;
esac
printf '    traefik answered %s through the bouncer\n' "$CODE"

# ---- 5. revoke the previous bouncers ----------------------------------------
log "Revoking previous bouncers"
OLD=$(docker exec crowdsec cscli bouncers list --output json 2>/dev/null \
      | python3 -c 'import json,sys
try: rows=json.load(sys.stdin)
except Exception: sys.exit(0)
for b in rows:
    n=b.get("name","")
    if n and n!=sys.argv[1]: print(n)' "$NEW_BOUNCER" || true)

if [ -z "$OLD" ]; then
    printf '    none to revoke\n'
else
    printf '%s\n' "$OLD" | while read -r b; do
        [ -n "$b" ] || continue
        printf '    deleting %s\n' "$b"
        docker exec crowdsec cscli bouncers delete "$b" || printf '    (could not delete %s)\n' "$b"
    done
fi

log "Done"
docker exec crowdsec cscli bouncers list
cat <<'EOS'

The old bouncer keys are now revoked. The key that was committed to the public
repository (traefik-dynamic.yaml, before this change) no longer authenticates.

CROWDSEC_LAPI_KEY now lives in .env, which is gitignored. The repo copy of
traefik-dynamic.yaml carries the placeholder; install-traefik-config.sh (run
by restart.sh) substitutes it on every deploy and refuses to install an
unsubstituted file.

EOS
