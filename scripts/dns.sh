#!/usr/bin/env bash
# Run DNSControl against dns/dnsconfig.js.
#   check    validate the config offline, no API key needed
#   preview  show what push would change in the live zone
#   push     apply the config to the live zone at http.net
# The API key comes from HTTPNET_API_KEY: set it in the environment
# or in a .env file in the repo root (see .env.example). .env is not in git.
set -euo pipefail
cd "$(dirname "$0")/.."

cmd=${1:?usage: scripts/dns.sh check|preview|push}

case "$cmd" in
  check)
    exec dnscontrol check --config dns/dnsconfig.js
    ;;
  preview|push)
    if [ -f .env ]; then
      set -a; . ./.env; set +a
    fi
    : "${HTTPNET_API_KEY:?is not set. Put it into .env, see .env.example}"
    exec dnscontrol "$cmd" --config dns/dnsconfig.js --creds dns/creds.json
    ;;
  *)
    echo "unknown command: $cmd (use check, preview or push)" >&2
    exit 2
    ;;
esac
