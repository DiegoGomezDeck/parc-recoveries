#!/usr/bin/env bash
# Usage: ./build-ugh-pack.sh [ugh.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-ugh.dsk}"
readonly PACK_SHA256="5030e457e5cacaacff009cdbf956a920ccfb76d1f393549ed400151c59028c41"

insert_outline() {
  tr '\n' '\r' < "$ROOT/alto.outline.txt" > "$WORK/alto.outline"
  insert_in_diablo31 "$WORK/pack" "$WORK/alto.outline" alto.outline.
}

copy_os_pack "$WORK/pack"
insert_downloads "$WORK/pack" "$ROOT/ugh-files"
insert_outline
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
