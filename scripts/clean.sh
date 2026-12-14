#!/usr/bin/env bash
# Remove the build output and Hugo's generated resources (link-preview images).
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf public resources/_gen .hugo_build.lock
