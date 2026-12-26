#!/usr/bin/env bash
# Sourced by the recipes that build Diablo 44 packs. They clean up "$WORK".

readonly WORK="$(mktemp -d)"
readonly PALO_COMMIT="5998a08186660786566d16b57f386d90083012d9"
readonly PALO_URL="https://codeload.github.com/hsnaves/palo/tar.gz/$PALO_COMMIT"
readonly PALO="$WORK/palo-$PALO_COMMIT/src"
readonly CREATION_TIME="315532800"
readonly ALTO_FILES_COMMIT="04de73a891b9ff0d2f9b8d4824d3349e50c86ca5"
readonly ALTO_FILES_URL="https://raw.githubusercontent.com/hsnaves/alto_files/$ALTO_FILES_COMMIT"
readonly OS_PACK_SHA256="1bf1b229a567c1f9551fc77bc7662ad7317ae1094fa158528466850f79f9761c"
readonly MESA_COPYDISK_URL="https://xeroxalto.computerhistory.org/Indigo/BasicDisks/MesaProg.BFS!12"
readonly MESA_COPYDISK_SHA256="f9eea0906468bee1b2241656cc74c42e77936641bb404e9b6b49ba4727d777a3"
readonly OS_FILES="Sys.Boot. Executive.Run. SysFont.Al. Swat. Swatee. SYS.ERRORS. user.cm."

download() {
  local url="$1" file="$2" sha256="$3"
  curl -f -s -S -L --retry 3 -o "$file" "$url"
  verify "$file" "$sha256"
}

verify() {
  if [ "$(shasum -a 256 "$1" | cut -d ' ' -f 1)" != "$2" ]; then
    echo "$1 does not have the expected sha256 $2" >&2
    return 1
  fi
}

fetch_palo() {
  curl -f -s -S -L --retry 3 -o "$WORK/palo.tar.gz" "$PALO_URL"
  tar -x -z -f "$WORK/palo.tar.gz" -C "$WORK"
  sed "s/time(&finfo.created);/finfo.created = $CREATION_TIME;/" "$PALO/fs/file.c" > "$WORK/file.c"
  mv "$WORK/file.c" "$PALO/fs/file.c"
}

build_par() {
  local name="$1" cylinders="$2" sectors="$3"
  sed -e "s/dg.num_cylinders = 203;/dg.num_cylinders = $cylinders;/" -e "s/dg.num_sectors = 12;/dg.num_sectors = $sectors;/" "$PALO/par.c" > "$WORK/$name.c"
  cc -O2 -I"$PALO" -o "$WORK/$name" "$WORK/$name.c" "$PALO"/fs/*.c "$PALO/common/utils.c"
}

build_diablo44_tools() {
  fetch_palo
  build_par par-diablo31 203 12
  build_par par-diablo44 406 12
}

format_pack_with_os() {
  local pack="$1" file
  download "$ALTO_FILES_URL/disks/good/os20.16.empty.dsk" "$WORK/os.dsk" "$OS_PACK_SHA256"
  mkdir -p "$WORK/os"
  "$WORK/par-diablo44" -1 "$pack" -f -rw > "$WORK/par.log"
  for file in $OS_FILES; do
    "$WORK/par-diablo31" -1 "$WORK/os.dsk" -e "$file" "$WORK/os/$file" >> "$WORK/par.log"
    insert_file "$pack" "$WORK/os/$file" "$file"
  done
  "$WORK/par-diablo44" -1 "$pack" -b Sys.Boot. -rw >> "$WORK/par.log"
}

insert_file() {
  local pack="$1" file="$2" name="$3"
  "$WORK/par-diablo44" -1 "$pack" -i "$file" "$name" -rw >> "$WORK/par.log"
}

insert() {
  insert_file "$WORK/pack" "$1" "$(basename "$1")."
}

insert_listed() {
  local name
  while read -r name; do
    insert "$WORK/$name"
  done < "$1"
}

insert_text() {
  local name="$(basename "$1")"
  tr '\n' '\r' < "$1" > "$WORK/$name"
  insert "$WORK/$name"
}

insert_mesa_files() {
  extract_from_mesa_disk $(cat "$1")
  insert_listed "$1"
}

patch_source() {
  local source="$1" patch="$2"
  if [ -e "$patch" ]; then
    tr '\r' '\n' < "$source" > "$WORK/original"
    patch -s -o "$WORK/patched" "$WORK/original" "$patch"
    tr '\n' '\r' < "$WORK/patched" > "$source"
  fi
}

insert_sources() {
  local list="$1" patches="${2:-}" url name sha256
  while read -r url name sha256; do
    download "$url" "$WORK/$name" "$sha256"
    patch_source "$WORK/$name" "$patches/$name.patch"
    insert "$WORK/$name"
  done < "$list"
}

extract_from_mesa_disk() {
  local name
  download "$MESA_COPYDISK_URL" "$WORK/mesa-prog" "$MESA_COPYDISK_SHA256"
  "$WORK/par-diablo31" -1 "$WORK/mesa-prog" -ibfs -wfp -rw > "$WORK/read.log"
  for name in "$@"; do
    "$WORK/par-diablo31" -1 "$WORK/mesa-prog" -e "$name." "$WORK/$name" >> "$WORK/par.log"
  done
}

deliver_pack() {
  local pack="$1" sha256="$2" target="$3"
  verify "$pack" "$sha256"
  cp "$pack" "$target"
  echo "built $target"
}
