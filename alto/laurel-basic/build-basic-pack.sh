#!/usr/bin/env bash
# Usage: ./build-basic-pack.sh [basic.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-basic.dsk}"
readonly PACK_SHA256="ada07beebe6dd42c196ff5630829467762ecef8919618f0166bc13fd191f13d5"

insert_profile() {
  tr '\n' '\r' < "$ROOT/Laurel.Profile.txt" > "$WORK/Laurel.Profile"
  insert_in_diablo31 "$WORK/pack" "$WORK/Laurel.Profile" Laurel.Profile.
}

copy_os_pack "$WORK/pack"
insert_downloads "$WORK/pack" "$ROOT/basic-files"
insert_profile
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
