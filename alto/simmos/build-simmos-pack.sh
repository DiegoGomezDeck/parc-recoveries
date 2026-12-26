#!/usr/bin/env bash
# Usage: ./build-simmos-pack.sh [simmos.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-simmos.dsk}"
readonly PACK_SHA256="80cd375791288244bf7b118028399245dfd45370a543cbcde9f75e99bc9918e2"

insert_mesa() {
  local name
  extract_from_mesa_disk $(cat "$ROOT/mesa-files")
  while read -r name; do
    insert_in_diablo31 "$WORK/pack" "$WORK/$name" "$name."
  done < "$ROOT/mesa-files"
}

insert_programs() {
  local name
  for name in Shift.jam Chip.jam Wires.jam; do
    insert_text "$WORK/pack" "$ROOT/programs/$name" "$name"
  done
}

"$ROOT/../jam/build-jam-pack.sh" "$WORK/pack"
fetch_palo
build_par par-diablo31 203 12
insert_mesa
insert_downloads "$WORK/pack" "$ROOT/simmos-files"
insert_programs
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
