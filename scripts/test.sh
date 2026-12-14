#!/usr/bin/env bash
# Build the site into a temp folder and check the result:
#   - every myth page exists in its language, with a link-preview image
#   - the Umami tracking tag is in the production build
#   - the legal pages carry no [TODO ...] placeholders
# Unknown source ids already stop the build (see layouts/_partials/source-list.html).
set -euo pipefail
cd "$(dirname "$0")/.."

out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
scripts/build.sh --destination "$out" --quiet

fail=0
problem() { echo "FAIL: $*" >&2; fail=1; }

for lang in en de; do
  prefix=""; [ "$lang" = de ] && prefix="de/"
  for md in content/$lang/myths/*.md; do
    [ "$(basename "$md")" = _index.md ] && continue
    slug=$(sed -nE 's/^slug: *"?([^"]+)"?$/\1/p' "$md")
    [ -n "$slug" ] || { problem "$md has no slug"; continue; }
    page="$out/$prefix$slug/index.html"
    [ -f "$page" ] || { problem "$md did not produce /$prefix$slug/"; continue; }
    img=$(grep -oE '<meta property="?og:image"? content="?[^" >]+' "$page" | sed -E 's/.*content="?//')
    [ -n "$img" ] || { problem "/$prefix$slug/ has no og:image"; continue; }
    [ -f "$out/${img#https://prozesswichser.de/}" ] || problem "/$prefix$slug/ points to a missing image: $img"
  done
done

site_id=$(sed -nE 's/^ *site_id *= *"([^"]+)".*/\1/p' hugo.toml)
grep -q "data-website-id=\"\?$site_id" "$out/index.html" || problem "the Umami tag is missing on the home page"

if grep -rl '\[TODO' content/ >/dev/null; then
  problem "placeholders left in: $(grep -rl '\[TODO' content/ | tr '\n' ' ')"
fi

pages=$(find "$out" -name index.html | wc -l | tr -d ' ')
if [ "$fail" = 0 ]; then
  echo "ok: $pages pages built and checked"
else
  exit 1
fi
