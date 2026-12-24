#!/usr/bin/env bash
# Usage: ./build-fred-pack.sh [fred.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-fred.dsk}"
readonly PACK_SHA256="978a4af555d592db71596b5f7984892050dd63a041bca8914183957ef6bd316a"

insert_user_cm() {
  tr '\n' '\r' < "$ROOT/user.txt" > "$WORK/user.cm"
  insert_in_diablo31 "$WORK/pack" "$WORK/user.cm" user.cm.
}

copy_os_pack "$WORK/pack"
insert_downloads "$WORK/pack" "$ROOT/fred-files"
insert_user_cm
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
