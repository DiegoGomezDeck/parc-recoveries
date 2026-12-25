#!/usr/bin/env bash
# Usage: ./build-crumple-pack.sh [crumple.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-crumple.dsk}"
readonly PACK_SHA256="5645bce9e43ab3f96f1af7883b9ac24f602dbd70a0257bdb0ce70d02f4b0c588"

copy_os_pack "$WORK/pack"
insert_downloads "$WORK/pack" "$ROOT/crumple-files"
insert_text "$WORK/pack" "$ROOT/user.txt" user.cm
insert_text "$WORK/pack" "$ROOT/secret.txt" Secret.txt
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
