#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/extract-pictures.sh" "${SANDBOX}"
python3 - "${ROOT}/images/bitmaps.png" "${SANDBOX}" <<'PYTHON'
import sys
from PIL import Image

PLACES = {
    "lenna": (1246, 644), "turkey": (1246, 1192), "elf": (1894, 1475),
    "face0": (634, 644), "face1": (826, 644), "face2": (1018, 644),
    "face3": (634, 900), "face4": (826, 900), "face5": (1018, 900),
}
wallpaper = Image.open(sys.argv[1]).convert("1")
for name, (x, y) in PLACES.items():
    picture = Image.open(f"{sys.argv[2]}/{name}.png").convert("1")
    if wallpaper.crop((x, y, x + picture.width, y + picture.height)).tobytes() != picture.tobytes():
        sys.exit(f"FAILED: {name} is not the one of the wallpaper")
print("ok: extract-pictures takes out of the disks the pictures of the wallpaper")
PYTHON
