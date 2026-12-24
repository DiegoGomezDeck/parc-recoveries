#!/usr/bin/env bash
# Usage: ./build-gypsy-pack.sh [gypsy.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly PACK="${1:-gypsy.dsk}"
readonly WORK="$(mktemp -d)"
readonly PALO_COMMIT="5998a08186660786566d16b57f386d90083012d9"
readonly CONTRALTO2_COMMIT="e3681fbc30d129172b4c306aaee8c4e71ae1a458"
readonly PALO_URL="https://codeload.github.com/hsnaves/palo/tar.gz/$PALO_COMMIT"
readonly MUSIC_PACK_URL="https://raw.githubusercontent.com/jdersch/Contralto2/$CONTRALTO2_COMMIT/Contralto/Disks/music.dsk"
readonly PACK_SHA256="d5e07bdb40f25e96982b6c6fcfde1ff0dc799a5b63802057e07dce6523e1a814"
readonly FILES_GYPSY_REPLACES="chrisrock.sv2. emusic.sv2. fbrand3.sv2. feasting.sv2. ftest.sv2."
readonly CREATION_TIME="315532800"

trap 'rm -rf "$WORK"' EXIT

download() {
  curl -f -s -S -L --retry 3 -o "$2" "$1"
}

verify() {
  if [ "$(shasum -a 256 "$1" | cut -d ' ' -f 1)" != "$2" ]; then
    echo "$1 does not have the expected sha256 $2" >&2
    return 1
  fi
}

build_par() {
  local source="$WORK/palo-$PALO_COMMIT/src"
  download "$PALO_URL" "$WORK/palo.tar.gz"
  tar -x -z -f "$WORK/palo.tar.gz" -C "$WORK"
  sed "s/time(&finfo.created);/finfo.created = $CREATION_TIME;/" "$source/fs/file.c" > "$WORK/file.c"
  mv "$WORK/file.c" "$source/fs/file.c"
  cc -O2 -I"$source" -o "$WORK/par" "$source/par.c" "$source"/fs/*.c "$source/common/utils.c"
}

par() {
  "$WORK/par" -1 "$WORK/gypsy.dsk" "$@" -rw > "$WORK/par.log"
}

remove_files_to_make_room() {
  local file
  for file in $FILES_GYPSY_REPLACES; do
    par -r "$file"
  done
}

insert_gypsy_files() {
  local url name sha256
  while read -r url name sha256; do
    download "$url" "$WORK/$name"
    verify "$WORK/$name" "$sha256"
    par -i "$WORK/$name" "$name"
  done < "$ROOT/gypsy-files"
}

build_par
download "$MUSIC_PACK_URL" "$WORK/gypsy.dsk"
remove_files_to_make_room
insert_gypsy_files
"$ROOT/prepare-pack-for-1975-os" "$WORK/gypsy.dsk"
verify "$WORK/gypsy.dsk" "$PACK_SHA256"
cp "$WORK/gypsy.dsk" "$PACK"
echo "built $PACK"
