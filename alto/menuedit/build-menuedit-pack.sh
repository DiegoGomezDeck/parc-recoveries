#!/usr/bin/env bash
# Usage: ./build-menuedit-pack.sh [menuedit.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-menuedit.dsk}"
readonly PACK_SHA256="5ed4c013556b1f64bee46853e911131159d7340e1555c6a9d6f62f9f5754837a"
readonly BCPL_PACK_SHA256="70299d7461c014b679fd39abebe8debce4c5768cc20cb0a1ccfe9a70eda3fcd2"

copy_bcpl_pack() {
  fetch_palo
  build_par par-diablo31 203 12
  download "$ALTO_FILES_URL/disks/good/bcpl.dsk" "$1" "$BCPL_PACK_SHA256"
}

copy_bcpl_pack "$WORK/pack"
insert_downloads "$WORK/pack" "$ROOT/menuedit-files"
insert_text "$WORK/pack" "$ROOT/lamp.txt" Lamp.bcpl
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
