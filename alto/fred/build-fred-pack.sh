#!/usr/bin/env bash
# Usage: ./build-fred-pack.sh [fred.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo44.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-fred.dsk}"
readonly PACK_SHA256="978a4af555d592db71596b5f7984892050dd63a041bca8914183957ef6bd316a"

insert_in_diablo31() {
  "$WORK/par-diablo31" -1 "$WORK/pack" -i "$1" "$2" -rw >> "$WORK/par.log"
}

insert_program_files() {
  local url name sha256
  while read -r url name sha256; do
    download "$url" "$WORK/$name" "$sha256"
    insert_in_diablo31 "$WORK/$name" "$name."
  done < "$ROOT/fred-files"
}

insert_user_cm() {
  tr '\n' '\r' < "$ROOT/user.txt" > "$WORK/user.cm"
  insert_in_diablo31 "$WORK/user.cm" user.cm.
}

fetch_palo
build_par par-diablo31 203 12
download "$ALTO_FILES_URL/disks/good/os20.16.empty.dsk" "$WORK/pack" "$OS_PACK_SHA256"
insert_program_files
insert_user_cm
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
