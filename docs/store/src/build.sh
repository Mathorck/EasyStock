#!/usr/bin/env bash
# Builds the Google Play store assets into docs/store/<lang>/.
# Needs chromium and ImageMagick. Usage: docs/store/src/build.sh
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)"
STORE="$(dirname "$SRC")"
SHOTS="$(cd "$STORE/../images/screenshots" && pwd)"
BG='#31442d'
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT

enc() { python3 -c 'import sys,urllib.parse;print(urllib.parse.quote(sys.argv[1]))' "$1"; }

render() { # html query width height out
  chromium --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
    --user-data-dir="$TMP/profile" --allow-file-access-from-files \
    --window-size="$3,$4" --screenshot="$TMP/raw.png" "file://$SRC/$1?$2" >/dev/null 2>&1
  magick "$TMP/raw.png" -background "$BG" -alpha remove -alpha off \
    -gravity north-west -crop "${3}x${4}+0+0" +repage PNG24:"$5"
}

# lang | file | headline (html) | subtitle
SLIDES=$(cat <<'T'
en|stock-list|Your stock, <em>at a glance</em>|Search, filter and spot low stock instantly
en|scan-unknown-tag|Tap an <em>NFC tag</em>|Link any tag to an article or a location
en|article-detail|Every article, <em>every detail</em>|Photos, properties, stock and its NFC tag
en|location-contents|Scan a shelf, <em>see inside</em>|Contents of a location and its sub-locations
en|review-checklist|Stock reviews <em>made simple</em>|Check each article and catch discrepancies
en|backup|<em>Offline.</em> No account.|Data stays on your phone. Back up by file, QR or Wi-Fi
T
)

declare -A FEATURE=([en]=$'Offline stock management with NFC tags.\nNo account, no cloud.')

for lang in "${!FEATURE[@]}"; do
  out="$STORE/$lang"; mkdir -p "$out"
  render feature.html "p=$(enc "${FEATURE[$lang]}")" 1024 500 "$out/feature-graphic.png"
  n=0
  while IFS='|' read -r l file title sub; do
    [[ "$l" == "$lang" ]] || continue
    n=$((n+1))
    render screenshot.html "t=$(enc "$title")&s=$(enc "$sub")&i=$(enc "file://$SHOTS/$file.png")" \
      1080 1920 "$out/phone-$n-$file.png"
  done <<< "$SLIDES"
done

render icon.html "" 512 512 "$STORE/icon-512.png"

magick identify -format '%f %wx%h %[channels] %b\n' "$STORE"/icon-512.png "$STORE"/*/*.png
