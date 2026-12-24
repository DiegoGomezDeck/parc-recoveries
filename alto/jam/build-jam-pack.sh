#!/usr/bin/env bash
# Usage: ./build-jam-pack.sh [jam.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-jam.dsk}"
readonly PACK_SHA256="02b4aa2d21adebafe5da52f7c95ea63b192b0adfa5678b74611e2649c090d2b7"

copy_os_pack "$WORK/pack"
insert_downloads "$WORK/pack" "$ROOT/jam-files"
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
