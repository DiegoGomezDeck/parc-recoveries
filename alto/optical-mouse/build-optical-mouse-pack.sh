#!/usr/bin/env bash
# Usage: ./build-optical-mouse-pack.sh [optical-mouse.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-optical-mouse.dsk}"
readonly PACK_SHA256="09eec86f6002f8bdd96be6c2603837413fbea6073477fd8479947bdb26f9f2eb"

insert_icarus() {
  local pack="$1" name
  "$ROOT/../stanford-disk/build-stanford-pack.sh" "$WORK/stanford"
  while read -r name; do
    "$WORK/par-diablo31" -1 "$WORK/stanford" -e "$name." "$WORK/$name" >> "$WORK/par.log"
    insert_in_diablo31 "$pack" "$WORK/$name" "$name."
  done < "$ROOT/icarus-files"
}

copy_os_pack "$WORK/pack"
insert_icarus "$WORK/pack"
insert_downloads "$WORK/pack" "$ROOT/optical-mouse-files"
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
