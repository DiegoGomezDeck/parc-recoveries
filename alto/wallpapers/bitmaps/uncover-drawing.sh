#!/usr/bin/env bash
# Usage: ./uncover-drawing.sh finished.png menu-hidden.png drawing.png

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

PYTHONPATH="$ROOT/../shared:$ROOT" python3 - "$@" <<'PYTHON'
import sys
from PIL import Image
from bitmaps_wallpaper import uncovered

finished, menu_hidden, drawing = sys.argv[1:]
uncovered(Image.open(finished).convert("L"), Image.open(menu_hidden).convert("L")).save(drawing)
PYTHON
