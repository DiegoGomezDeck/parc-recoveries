#!/usr/bin/env bash
# Usage: ./build-font-wallpapers.sh [folder]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../../shared/diablo44.sh"
trap 'rm -rf "$WORK"' EXIT

export PYTHONPATH="$ROOT/../shared"
readonly TARGET="${1:-.}"

download_fonts() {
  local url name sha256 suffix
  while read -r url name sha256; do
    suffix="${url##*.}"
    mkdir -p "$(dirname "$WORK/fonts/$name")"
    download "$url" "$WORK/fonts/$name.$suffix" "$sha256"
  done < "$ROOT/font-files"
}

download_fonts
mkdir -p "$TARGET"
python3 "$ROOT/grid_wallpaper.py" "$WORK/fonts" "$ROOT/big.layout" "$TARGET/big.png"
python3 "$ROOT/grid_wallpaper.py" "$WORK/fonts" "$ROOT/words.layout" "$TARGET/words.png"
python3 "$ROOT/names_wallpaper.py" "$WORK/fonts" "$ROOT/names.layout" "$TARGET/names.png"
python3 "$ROOT/everything_wallpaper.py" "$WORK/fonts" "$TARGET/everything.png"
echo "built big.png, words.png, names.png and everything.png in $TARGET"
