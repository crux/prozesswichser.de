#!/usr/bin/env bash
# Print the Makefile targets that carry a "## description" comment.
set -euo pipefail
grep -hE '^[a-zA-Z_-]+:.*## ' "$@" | awk -F':.*## ' '{ printf "  make %-12s %s\n", $1, $2 }'
