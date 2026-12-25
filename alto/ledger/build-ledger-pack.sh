#!/usr/bin/env bash
# Usage: ./build-ledger-pack.sh [ledger.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-ledger.dsk}"
readonly PACK_SHA256="bf3cabbe1cf5f8b52d1cb16a3d9beceff2d06713a0e14bd26b3d13bf4d26ebc2"

insert_mesa() {
  local pack="$1" name
  extract_from_mesa_disk RunMesa.run Mesa.image MesaFont.strike
  for name in RunMesa.run Mesa.image MesaFont.strike; do
    insert_in_diablo31 "$pack" "$WORK/$name" "$name."
  done
}

copy_os_pack "$WORK/pack"
insert_mesa "$WORK/pack"
insert_downloads "$WORK/pack" "$ROOT/ledger-files"
insert_text "$WORK/pack" "$ROOT/user.txt" user.cm
insert_text "$WORK/pack" "$ROOT/home.txt" Home.data
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
