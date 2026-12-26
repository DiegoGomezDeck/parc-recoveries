#!/usr/bin/env bash
# Usage: ./build-beads-pack.sh [beads.dsk44]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo44.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-beads.dsk44}"
readonly PACK_SHA256="6ed140ee66e317ea046af3ba271bf723ef3565ba2fcf58ca0927f4e0dd36b6eb"

extract_mesa5_files() {
  local name
  "$ROOT/../mesa-5/build-mesa5-packs.sh" "$WORK"
  while read -r name; do
    "$WORK/par-diablo44" -1 "$WORK/mesa5-dp0.dsk44" -2 "$WORK/mesa5-dp1.dsk44" -e "$name." "$WORK/$name" >> "$WORK/par.log"
  done < "$ROOT/mesa5-files"
}

build_diablo44_tools
format_pack_with_os "$WORK/pack"
extract_mesa5_files
insert_listed "$ROOT/mesa5-files"
insert_sources "$ROOT/beads-files"
insert_text "$ROOT/compile-beads.cm"
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
