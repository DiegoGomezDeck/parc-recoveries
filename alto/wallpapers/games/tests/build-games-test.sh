#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"

trap 'rm -rf "${SANDBOX}"' EXIT

cut_into_screens() {
   python3 - "$1" "$2" "${ROOT}/games" <<'PYTHON'
import sys
from pathlib import Path
from PIL import Image

wallpaper, folder, games = Image.open(sys.argv[1]), Path(sys.argv[2]), Path(sys.argv[3]).read_text().split("\n")
for index, line in enumerate(filter(None, games)):
    x, y = index % 5 * 606, index // 5 * 808
    wallpaper.crop((x, y, x + 606, y + 808)).save(folder / f"{line.split()[0]}.png")
PYTHON
}

mkdir "${SANDBOX}/screens"
cut_into_screens "${ROOT}/images/games.png" "${SANDBOX}/screens"
"${ROOT}/build-games.sh" "${SANDBOX}/screens" "${SANDBOX}"
python3 "${ROOT}/../shared/assert-same-picture.py" "${ROOT}/images/games.png" "${SANDBOX}/games.png"
rm "${SANDBOX}/screens/pinball.png"
if "${ROOT}/build-games.sh" "${SANDBOX}/screens" "${SANDBOX}" 2> /dev/null; then
   echo "FAILED: build-games makes a wallpaper without the screen of Pinball"
   exit 1
fi
echo "ok: build-games stops when a screen is missing"
