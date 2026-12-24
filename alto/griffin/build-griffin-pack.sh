#!/usr/bin/env bash
# Usage: ./build-griffin-pack.sh [griffin.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-griffin.dsk}"
readonly PACK_SHA256="31d65ed5a369641232caa09fd71471cf60343d5048b3cbf2b36761043aa52322"

copy_os_pack "$WORK/pack"
insert_downloads "$WORK/pack" "$ROOT/griffin-files"
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
