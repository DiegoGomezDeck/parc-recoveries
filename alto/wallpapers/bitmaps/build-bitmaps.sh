#!/usr/bin/env bash
# Usage: ./build-bitmaps.sh pieces [folder]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly PIECES="$1"
readonly TARGET="${2:-.}"

mkdir -p "$TARGET"
PYTHONPATH="$ROOT/../shared" python3 "$ROOT/bitmaps_wallpaper.py" "$PIECES" "$TARGET/bitmaps.png"
echo "built bitmaps.png in $TARGET"
