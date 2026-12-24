#!/usr/bin/env bash
# Usage: ./build-mesa6-pack.sh [mesa6.dsk44]

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/../shared/diablo44.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-mesa6.dsk44}"
readonly COPYDISK_URL="https://xeroxalto.computerhistory.org/Indigo/BasicDisks/Mesa6-14.bfs!4"
readonly COPYDISK_SHA256="72b9772298fdf810419cd2c22cdd23d70b82ec8ed02018dc6d7f52f67f2dae3b"
readonly PACK_SHA256="83f2b7ea93f2f52b73c0e682f7c0a0ff861ef7ea9369c4e4d359821f536b1e88"
readonly FILES_OF_THE_OLD_PACK_ITSELF=">SysDir. DiskDescriptor. Sys.Boot. Swat. Swatee."

files_to_copy() {
  "$WORK/par-14-sectors" -1 "$WORK/mesa6-14" -d '<SysDir.' | awk -v left_out="$FILES_OF_THE_OLD_PACK_ITSELF" '
    BEGIN { split(left_out, names, " "); for (i in names) skipped[names[i]] = 1 }
    $1 ~ /^[0-9]+$/ && !($6 in skipped) { print $6 }
  '
}

copy_files() {
  local file
  mkdir -p "$WORK/files"
  for file in $(files_to_copy); do
    "$WORK/par-14-sectors" -1 "$WORK/mesa6-14" -e "$file" "$WORK/files/$file" >> "$WORK/par.log"
    insert_file "$WORK/mesa6" "$WORK/files/$file" "$file"
  done
}

build_diablo44_tools
build_par par-14-sectors 406 14
download "$COPYDISK_URL" "$WORK/mesa6-14" "$COPYDISK_SHA256"
"$WORK/par-14-sectors" -1 "$WORK/mesa6-14" -ibfs -wfp -rw > "$WORK/read.log"
format_pack_with_os "$WORK/mesa6"
copy_files
deliver_pack "$WORK/mesa6" "$PACK_SHA256" "$PACK"
