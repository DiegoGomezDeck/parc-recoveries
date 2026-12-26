#!/usr/bin/env bash
# Usage: ./extract-pictures.sh [folder]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../../shared/diablo44.sh"
trap 'rm -rf "$WORK"' EXIT

readonly CONTRALTO2_URL="https://raw.githubusercontent.com/jdersch/Contralto2/158729572672b2c39f45021a352ae6a5a37c71a2"
readonly TARGET="${1:-.}"

extract() {
  local url="$1" sha256="$2" disk="$WORK/$(basename "$1")" file
  shift 2
  download "$url" "$disk" "$sha256"
  for file in "$@"; do
    "$WORK/par-diablo31" -1 "$disk" -e "$file." "$WORK/$file" >> "$WORK/par.log"
  done
}

fetch_palo
build_par par-diablo31 203 12
extract "$CONTRALTO2_URL/Contralto/Disks/games.dsk" 94f09247a56edcfcfbeb8de6ad72d35c737f01e2b6645ce3052f83bacd9f33a0 cutie.run MugShot.RUN
extract "$ALTO_FILES_URL/disks/good/gamesb.dsk" a59aacdb88abf8d9724dcd592b888855421bdf38b2e160f4f4ba40aa66e5fb22 Turkey.Run
extract "$ALTO_FILES_URL/disks/good/st76.dsk" 6a136cef819b9ff85bc47ddb8713eb3a6d7312888b5d08bc699c1dc864748844 elf.pic
mkdir -p "$TARGET"
python3 "$ROOT/pictures_of_programs.py" "$WORK" "$TARGET"
echo "extracted lenna.png, turkey.png, elf.png and face0.png to face5.png in $TARGET"
