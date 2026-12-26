#!/usr/bin/env bash
# Usage: ./build-mockingbird-pack.sh [mockingbird.dsk44]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo44.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-mockingbird.dsk44}"
readonly PACK_SHA256="539aa10de8d2cff90791dc03de85753f3e5c7533a729aa2b2f95468b898534d4"
readonly MESA6_COPYDISK_URL="https://xeroxalto.computerhistory.org/Indigo/BasicDisks/Mesa6-14.bfs!4"
readonly MESA6_COPYDISK_SHA256="72b9772298fdf810419cd2c22cdd23d70b82ec8ed02018dc6d7f52f67f2dae3b"

insert_real_numbers() {
  local name
  build_par par-14-sectors 406 14
  download "$MESA6_COPYDISK_URL" "$WORK/mesa6" "$MESA6_COPYDISK_SHA256"
  "$WORK/par-14-sectors" -1 "$WORK/mesa6" -ibfs -wfp -rw > "$WORK/read.log"
  while read -r name; do
    "$WORK/par-14-sectors" -1 "$WORK/mesa6" -e "$name." "$WORK/$name" >> "$WORK/par.log"
  done < "$ROOT/real-files"
  insert_listed "$ROOT/real-files"
}

build_diablo44_tools
format_pack_with_os "$WORK/pack"
insert_mesa_files "$ROOT/mesa-files"
insert_real_numbers
insert_sources "$ROOT/mockingbird-files" "$ROOT/patches"
insert_text "$ROOT/compile-mockingbird.cm"
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
