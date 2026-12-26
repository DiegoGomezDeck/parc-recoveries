#!/usr/bin/env bash
# Usage: ./build-pygmalion-pack.sh [pygmalion.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-pygmalion.dsk}"
readonly PACK_SHA256="f466fb5a8b575a123aa65e415441b778dd3dbea3d95709b9eb51d4bf13d9ab47"
readonly CONTRALTO2_COMMIT="e3681fbc30d129172b4c306aaee8c4e71ae1a458"
readonly SMALLTALK_PACK_URL="https://raw.githubusercontent.com/jdersch/Contralto2/$CONTRALTO2_COMMIT/Contralto/Disks/animation.dsk"
readonly SMALLTALK_PACK_SHA256="fbc4742e1e2c61e16337c258bd13082e64d38c8e739e824967a87f688c0437dd"
readonly FIRST_DEFINITIONS="penup icon disk opcode text opdisplay opshape"

extract_smalltalk() {
  download "$SMALLTALK_PACK_URL" "$WORK/animation" "$SMALLTALK_PACK_SHA256"
  mkdir "$WORK/files"
  (cd "$WORK/files" && "$WORK/par-diablo31" -1 "$WORK/animation" -s > "$WORK/par.log" 2>&1) || true
}

copy_smalltalk() {
  local name
  "$WORK/par-diablo31" -1 "$WORK/pack" -f -rw >> "$WORK/par.log" 2>&1
  while read -r name; do
    insert_in_diablo31 "$WORK/pack" "$WORK/files/$name" "$name"
  done < "$ROOT/smalltalk-files"
  "$WORK/par-diablo31" -1 "$WORK/pack" -b BOOT. -rw >> "$WORK/par.log"
}

insert_listing() {
  local part
  patch -s -o "$WORK/pygmalion.txt" "$ROOT/pygmalion.txt" "$ROOT/patches/pygmalion.txt.patch"
  "$ROOT/split-listing" "$WORK/pygmalion.txt" "$WORK/pygmalion" $FIRST_DEFINITIONS
  for part in "$WORK"/pygmalion?.st; do
    insert_in_diablo31 "$WORK/pack" "$part" "$(basename "$part")."
  done
}

insert_expressions() {
  "$ROOT/encode-expressions" "$ROOT/$1.txt" > "$WORK/$1.st"
  insert_in_diablo31 "$WORK/pack" "$WORK/$1.st" "$1.st."
}

fetch_palo
build_par par-diablo31 203 12
extract_smalltalk
copy_smalltalk
insert_listing
insert_expressions start
insert_expressions factorial
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
