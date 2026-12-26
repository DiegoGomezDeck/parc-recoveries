#!/usr/bin/env bash
# Usage: ./build-mouse-pointers.sh [folder]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly TARGET="${1:-.}"

mkdir -p "$TARGET"
PYTHONPATH="$ROOT/../shared" python3 "$ROOT/mouse_pointers.py" "$ROOT/pointers" "$TARGET/mouse-pointers.png"
echo "built mouse-pointers.png in $TARGET"
