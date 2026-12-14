#!/usr/bin/env bash
# Run DNSControl against dns/dnsconfig.js.
#   lookup   ask the nameserver directly with dig: no API, no key
#            DNS_SERVER overrides the server, e.g. DNS_SERVER=1.1.1.1
#   check    validate the config offline, no API key needed
#   creds    read-only: check the API key, list the zones it can see
#   export   read-only: save the live zone to dns/x.zone-<time>.txt
#   preview  show what push would change in the live zone
#   push     apply the config to the live zone at http.net
# The API key comes from HTTPNET_API_KEY: set it in the environment
# or in a .env file in the repo root (see .env.example). .env is not in git.
set -euo pipefail
cd "$(dirname "$0")/.."

# Read NAME=value lines from .env as plain text. The file is never run as
# shell code, so a key with characters like & ; ? $ stays intact.
# A variable that is already set in the environment wins.
load_env() {
  [ -f .env ] || return 0
  local line name value
  while IFS= read -r line || [ -n "$line" ]; do
    case "$line" in ''|'#'*) continue ;; esac
    name=${line%%=*}
    value=${line#*=}
    [[ "$name" =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]] || continue
    case "$value" in
      \"*\") value=${value#\"}; value=${value%\"} ;;
      \'*\') value=${value#\'}; value=${value%\'} ;;
    esac
    [ -n "${!name:-}" ] || export "$name=$value"
  done < .env
}

# Push only after a clean preview and an explicit "yes".
# Refuses when the preview fails or changes any NS record: the zone's
# NS records must never change by accident (they once nearly did).
guarded_push() {
  local out answer
  echo "== preview =="
  if ! out=$(dnscontrol preview --config dns/dnsconfig.js --creds dns/creds.json 2>&1); then
    echo "$out"
    echo "REFUSED: the preview failed. Nothing was pushed." >&2
    exit 1
  fi
  echo "$out"
  if grep -qE '(CREATE|DELETE|MODIFY|CHANGE) [^ ]+ NS ' <<<"$out"; then
    echo "REFUSED: the preview changes NS records. Nothing was pushed." >&2
    exit 1
  fi
  if grep -qiE 'error' <<<"$out"; then
    echo "REFUSED: the preview reports an error. Nothing was pushed." >&2
    exit 1
  fi
  if grep -qE '^Done\. 0 corrections' <<<"$out"; then
    echo "Nothing to push."
    return 0
  fi
  read -r -p "Push these changes to the live zone? Type yes: " answer
  if [ "$answer" != yes ]; then
    echo "Not pushed."
    exit 1
  fi
  echo "== push =="
  dnscontrol push --config dns/dnsconfig.js --creds dns/creds.json
}

# Every record type the zone uses, asked at one nameserver.
# Left: the name and type asked about. Right: the answer, or (none).
lookup() {
  local server=${DNS_SERVER:-ns1.routing.net} zone=prozesswichser.de t
  echo "asking $server"
  ask() {
    local answer
    answer=$(dig +short "@$server" "$1" "$2" | tr '\n' ' ')
    printf '  %-48s %-5s %s\n' "$1" "$2" "${answer:-(none)}"
  }
  for t in SOA NS A AAAA CAA TXT MX; do
    ask "$zone" "$t"
  done
  ask "www.$zone" CNAME
  ask "_dmarc.$zone" TXT
  ask "_github-pages-challenge-crux.$zone" TXT
}

cmd=${1:?usage: scripts/dns.sh lookup|check|creds|export|preview|push}

case "$cmd" in
  lookup)
    lookup
    ;;
  check)
    exec dnscontrol check --config dns/dnsconfig.js
    ;;
  creds|export|preview|push)
    load_env
    : "${HTTPNET_API_KEY:?is not set. Put it into .env, see .env.example}"
    case "$cmd" in
      creds)
        exec dnscontrol check-creds --creds dns/creds.json http.net
        ;;
      export)
        # The x. prefix keeps the backup out of git.
        out="dns/x.zone-$(date +%Y%m%d-%H%M%S).txt"
        dnscontrol get-zones --creds dns/creds.json --format=zone --out "$out" http.net prozesswichser.de
        echo "saved: $out"
        ;;
      preview)
        exec dnscontrol preview --config dns/dnsconfig.js --creds dns/creds.json
        ;;
      push)
        guarded_push
        ;;
    esac
    ;;
  *)
    echo "unknown command: $cmd (use lookup, check, creds, export, preview or push)" >&2
    exit 2
    ;;
esac
