#!/bin/sh
# Run before publishing: stops if a placeholder is still in a page, or a local link is broken.
cd "$(dirname "$0")/.." || exit 1
bad=$(grep -ln '{{' ./*.html || true)
[ -z "$bad" ] || { echo "Still has placeholders (fill ITCH_URL, STORE_URL, CONTACT_EMAIL): $bad"; exit 1; }
for f in ./*.html; do
  for l in $(grep -o 'href="[^"#:]*"' "$f" | cut -d'"' -f2); do
    [ -e "$l" ] || { echo "$f: broken link $l"; exit 1; }
  done
done
echo "site ok"
