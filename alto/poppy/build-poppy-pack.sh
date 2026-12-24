#!/usr/bin/env bash
# Usage: ./build-poppy-pack.sh [poppy.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-poppy.dsk}"
readonly PACK_SHA256="6a98caa8bbe8ea2685ac17da9d50b2931d855c262e7ae9a69dfcdce5bf28eb79"

insert_indexes_for_local_files() {
  local pack="$1" list="$2" url name sha256
  while read -r url name sha256; do
    download "$url" "$WORK/$name" "$sha256"
    LC_ALL=C perl -pe 's/\[ivy\]<poppy>//g' "$WORK/$name" > "$WORK/local-$name"
    insert_in_diablo31 "$pack" "$WORK/local-$name" "$name."
  done < "$list"
}

copy_os_pack "$WORK/pack"
insert_downloads "$WORK/pack" "$ROOT/poppy-files"
insert_indexes_for_local_files "$WORK/pack" "$ROOT/poppy-net-indexes"
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
