#!/usr/bin/env bash
# Usage: ./build-ale-pack.sh [ale.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-ale.dsk}"
readonly PACK_SHA256="66d235f0f1ac2e805ea57556d3a2b68f8d5b8dc2a00654f85e0d01b3458db9ee"

copy_os_pack "$WORK/pack"
insert_downloads "$WORK/pack" "$ROOT/ale-files"
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
