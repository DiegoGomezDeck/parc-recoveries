#!/usr/bin/env bash
# Usage: ./build-laurel-jam-pack.sh [laurel-jam.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-laurel-jam.dsk}"
readonly PACK_SHA256="9f875640561f9b785c8964a53b18d8dc1616fbcc111439178c1eb6b8fb807778"

copy_os_pack "$WORK/pack"
insert_downloads "$WORK/pack" "$ROOT/jam-files"
insert_text "$WORK/pack" "$ROOT/../laurel-basic/Laurel.Profile.txt" Laurel.Profile
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
