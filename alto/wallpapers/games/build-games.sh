#!/usr/bin/env bash
# Usage: ./build-games.sh screens [folder]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly SCREENS="$1"
readonly TARGET="${2:-.}"

mkdir -p "$TARGET"
PYTHONPATH="$ROOT/../shared" python3 "$ROOT/games_wallpaper.py" "$ROOT/games" "$SCREENS" "$TARGET/games.png"
echo "built games.png in $TARGET"
