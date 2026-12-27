#!/usr/bin/env bash
# Usage: ./build-poplar-pack.sh [poplar.dsk44]

set -euo pipefail
export LC_ALL=C

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo44.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-poplar.dsk44}"
readonly PACK_SHA256="1d5510bb823824eccb2bc321293973586cda7eee5c6d640fe452c86503d399d0"

extract_mesa5_files() {
  local name
  "$ROOT/../mesa-5/build-mesa5-packs.sh" "$WORK"
  while read -r name; do
    "$WORK/par-diablo44" -1 "$WORK/mesa5-dp0.dsk44" -2 "$WORK/mesa5-dp1.dsk44" -e "$name." "$WORK/$name" >> "$WORK/par.log"
  done < "$ROOT/mesa5-files"
}

insert_listing() {
  local source name
  for source in "$ROOT"/listing/*; do
    name="$(basename "$source")"
    if [ ! -e "$ROOT/ours/$name" ]; then
      tr '\n' '\r' < "$source" > "$WORK/$name"
      patch_source "$WORK/$name" "$ROOT/patches/$name.patch"
      insert "$WORK/$name"
    fi
  done
}

insert_ours() {
  local source
  for source in "$ROOT"/ours/*; do
    insert_text "$source"
  done
}

build_diablo44_tools
format_pack_with_os "$WORK/pack"
extract_mesa5_files
insert_listed "$ROOT/mesa5-files"
insert_listing
insert_ours
insert_sources "$ROOT/parc-files" "$ROOT/patches"
insert_text "$ROOT/compile-poplar.cm"
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
