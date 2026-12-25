#!/usr/bin/env bash
# Usage: ./build-viewdata-pack.sh [viewdata.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-viewdata.dsk}"
readonly PACK_SHA256="b8a50c79ba4b05df833fc49059306e16890b9acb2559a71a857a4df34d31b564"

insert_surface() {
  "$ROOT/write-surface" "$WORK/Test.Data"
  insert_in_diablo31 "$WORK/pack" "$WORK/Test.Data" Test.Data.
}

copy_os_pack "$WORK/pack"
insert_downloads "$WORK/pack" "$ROOT/viewdata-files"
insert_surface
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
