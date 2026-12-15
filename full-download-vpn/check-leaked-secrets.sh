#!/usr/bin/env bash
#
# check-leaked-secrets.sh — warn while .env still uses a credential that was
# published.
#
#     ./check-leaked-secrets.sh                   # report
#     ./check-leaked-secrets.sh --quiet-if-clean  # print nothing when clean
#
# Exit status: 0 = clean, 1 = at least one published value is still in use.
# Run by ./restart.sh as a warning; it never blocks a restart.
#
# Background
#   full-download-vpn/.env was committed to this public repository from
#   2025-09-20 to 2026-11-04, a CrowdSec bouncer key was committed in
#   traefik-dynamic.yaml, and API keys were hard-coded in docker-compose.yaml.
#   Deleting the files did not delete them from the git history: every one of
#   those values can still be downloaded by anyone. The only fix is to replace
#   them. Upstream's sample env files also carry example secrets, and at least
#   one of those was copied into this deployment's .env unchanged.
#
#   This script holds the SHA-256 of each such value - never the value - and
#   reports which variables in your .env still match one. The digests add no
#   exposure: the plaintext is already public in the same repository.
#
# What to do about a match
#   Replace the value at its source (Cloudflare, Google, NordVPN, Tailscale,
#   the application's own settings page ...), then update .env. For
#   POSTGRESQL_PASSWORD, change the role's password in PostgreSQL first:
#     docker exec -it postgresql psql -U <POSTGRESQL_USERNAME> -d postgres -c '\password'
#   AUTHENTIK_SECRET_KEY can simply be regenerated; everyone is logged out.
#   CROWDSEC_LAPI_KEY: ./rotate-crowdsec-key.sh
#
set -euo pipefail

cd "$( dirname "${BASH_SOURCE[0]}" )"

ENV_FILE="${ENV_FILE:-.env}"
QUIET_IF_CLEAN=0

case "${1:-}" in
    --quiet-if-clean) QUIET_IF_CLEAN=1 ;;
    -h|--help)        sed -n '2,11p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    "")               ;;
    *)                echo "unknown option: $1 (try --help)" >&2; exit 2 ;;
esac

[ -f "$ENV_FILE" ] || { echo "ERROR: $ENV_FILE not found in $(pwd)" >&2; exit 2; }
command -v sha256sum >/dev/null || { echo "ERROR: sha256sum not in PATH" >&2; exit 2; }

# sha256(value)  where the value was published
PUBLISHED=$(cat <<'DIGESTS'
0d3c35db770a2d7ff308d1481259a9ce57e5374a2073dd58794b88a8aa4598cb  committed .env
1e3d7a94d2ea1eb3284725655b9f5cce6bfedddd322d7bf8cbc471109f3531d5  committed .env
290e14fafa72927559ee78555e2436e569c8184aee49013050b8e2ea7e8cf298  committed .env
4a0b61dba126644142fd75a698e6285c1b74b077973e36ed397a3a853122ce34  committed .env
573cfee6394001df719aede89c0273c7ba79812c3c38c916aba34a8bc1f677ad  committed .env
6643a3acef9d577bc792b72b01fe77e516d628f1885f54622d2ff661a169ddf8  committed .env
740ecc344562853aa5f1523f80b88f0ab754221a7e5c84f11f503fe49ef7f3e6  committed .env
7ba67d12798de9dcf0ae67c8bd447fd63b6fcf16e4c57c1429a4f4a39e8e2066  committed .env
956e2f2132fb3ef34dce1212de607e5ef51b629b3d58e948423c56f087bd6f2e  committed .env
99cee6ae40dc59f762e3fa89890dbf3585f14750260576d3c53ab95d06027d6f  committed .env
9d0dee150f47cd915af4a1a7c71c8433baaf0d187987263efa97a92eb07a96b9  committed .env
ad37b1aa943e95841a59784e01b00327d240fb16426e5c5b5e9334fc7d17204e  committed .env
c22e6d9f66cf0838cab4ef728e3002d37529c8ad8d84ce131d266b34440192af  committed .env
d00f2616288f347fc6c5e21490c6258f62d60bdbbc9b8ee3a4a02c9015878092  committed .env
d9116dbf2cc69517d21e4e14a70e18f3c943bf3d1046813a27684a5fd6f6a6ff  committed .env
e6de4a28bcd374b5354ba19594c0396d49b2ae006aa66df556ffdcbff909b297  committed .env
edf4fc48b66af61cf238ed48c0f0ce5d2568485d0e96ec00996d5191af4bd750  committed .env
f4103489c8e3668dbfc97a41b9533796bc53960d10799c76ea9c4afade9f3a54  committed .env
f70cf524abb637928d1ae410ebab7135440318af822efb9be1f5a3d1b0a3cbc2  committed .env
3eb1bd439947eb762998e566ccc2e099c791118b2f40579cc4f7da2b5061b7f9  committed docker-compose.yaml
1e8ea6ba8e57c34c403c7107bd3c7539ec9573e60cd7923a782c763f4e88ba4c  committed traefik-dynamic.yaml
486d61c367fc26e0b2c5eaee9d0eecdfa888e9661e9342fe05bfc8660718f004  committed traefik-dynamic.yaml
09d23c1676d708e161c44e69583e101a1c17519b7936024ae4986e3dbfce61f9  upstream sample
0aa0782b06671c63c514d954055249515bc857f1bb4753f8a177c9bc1dda5989  upstream sample
108a9fa9f10a34febd23b04f1a01cee1e935cd10b46317f38fd03627892d00f4  upstream sample
19383f55e651f0614b58512c0c1c9abb3185e1962345a5b071ca374b4530ca11  upstream sample
2d4f8e1588edc746263d30941886f17a68b97e06c6221358f15a1d56f13a6001  upstream sample
a2e119ee50188908f6ba86ec9118c73d076f2ce2f54dad24ccc1009d1e702bab  upstream sample
d06d517b66b8b7d617b6878342bbb377dbdff1c867b6dd97d4a3935959c25888  upstream sample
e3379acc616d505afd23f233b73c19cbea5bc859a670ee1e15fd9611ed577b0d  upstream sample
f86edfe91537ec9c8a560cd4100d06325776dac869b862129eaac32ad7b71a25  upstream sample
faf8c5bc65f3f0f837aa6d3b21410f0d0264274a9de617fcac48f328037b87ba  upstream sample
DIGESTS
)

hits=()
while IFS= read -r line || [ -n "$line" ]; do
    line=${line%$'\r'}
    [[ "$line" =~ ^[A-Za-z_][A-Za-z0-9_]*= ]] || continue
    key=${line%%=*}
    val=${line#*=}
    val=${val%%[[:space:]]#*}                          # drop a trailing "  # comment"
    val="${val#"${val%%[![:space:]]*}"}"               # trim leading whitespace
    val="${val%"${val##*[![:space:]]}"}"               # trim trailing whitespace
    val=${val#\"}; val=${val%\"}                       # drop surrounding quotes
    [ ${#val} -ge 12 ] || continue

    digest=$(printf '%s' "$val" | sha256sum | cut -d ' ' -f1)
    if where=$(grep -m1 "^$digest  " <<<"$PUBLISHED"); then
        hits+=("$key  (${where#*  })")
    fi
done < "$ENV_FILE"

if [ ${#hits[@]} -eq 0 ]; then
    [ "$QUIET_IF_CLEAN" -eq 1 ] || echo "OK: no value in $ENV_FILE matches a credential published in this repository."
    exit 0
fi

echo
echo "WARNING: $ENV_FILE still uses ${#hits[@]} value(s) that are public:"
printf '   - %s\n' "${hits[@]}"
echo
echo "   Anyone can read these from the repository's git history (or, for"
echo "   'upstream sample', from the upstream project). Replace each one at its"
echo "   source, then update $ENV_FILE. See the header of $(basename "$0")."
echo
exit 1
