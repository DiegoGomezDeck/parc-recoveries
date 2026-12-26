#!/usr/bin/env bash
# Usage: ./draw-chip.sh [optical-mouse.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-optical-mouse.dsk}"
readonly CHIP="optical-mouse"
readonly HEIGHT="3072"

fetch_palo
build_par par-diablo31 203 12
"$WORK/par-diablo31" -1 "$PACK" -e NewMouseRev3.CIF. "$WORK/chip.cif" > "$WORK/par.log"
cp "$WORK/chip.cif" "$CHIP.cif"
python3 "$ROOT/chip_picture.py" "$CHIP.cif" "$CHIP-black-and-white.png" bw "$HEIGHT"
python3 "$ROOT/chip_picture.py" "$CHIP.cif" "$CHIP-color.png" color "$HEIGHT"
echo "drew $CHIP-black-and-white.png and $CHIP-color.png"
