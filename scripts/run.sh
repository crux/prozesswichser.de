#!/usr/bin/env bash
# Serve the site locally with live reload. Drafts are shown.
# PORT overrides the default port, for example: PORT=8080 make run
set -euo pipefail
cd "$(dirname "$0")/.."
hugo server --buildDrafts --port "${PORT:-1313}"
