#!/usr/bin/env bash
# Usage: ./build-tex-pack.sh [tex.dsk44]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo44.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-tex.dsk44}"
readonly PACK_SHA256="65e2f8bab679aa4ebf51758389b428140f5ef7aec961e4700ff7ed3f373f5e2c"
readonly EMPRESS_URL="https://xeroxalto.computerhistory.org/_cd8_/alto/empress.run!2"
readonly EMPRESS_SHA256="8a91507a05abc9db4e3c03f70ae1e01756b984ef9535547bcf2205b9d58b9d6a"

insert() {
  insert_file "$WORK/pack" "$1" "$(basename "$1")."
}

insert_mesa_compiler() {
  local name
  extract_from_mesa_disk $(cat "$ROOT/mesa-files")
  while read -r name; do
    insert "$WORK/$name"
  done < "$ROOT/mesa-files"
}

insert_empress() {
  download "$EMPRESS_URL" "$WORK/Empress.Run" "$EMPRESS_SHA256"
  insert "$WORK/Empress.Run"
}

insert_tex_sources() {
  local url name sha256
  while read -r url name sha256; do
    download "$url" "$WORK/$name" "$sha256"
    case "$name" in
      *.TFM | *.fonts) ;;
      *) patch_source "$name"; insert "$WORK/$name" ;;
    esac
  done < "$ROOT/tex-files"
}

patch_source() {
  local source="$WORK/$1" patch="$ROOT/patches/$1.patch"
  if [ -e "$patch" ]; then
    tr '\r' '\n' < "$source" > "$WORK/original"
    patch -s -o "$WORK/patched" "$WORK/original" "$patch"
    tr '\n' '\r' < "$WORK/patched" > "$source"
  fi
}

insert_metrics() {
  local metrics source font
  mkdir "$WORK/metrics"
  while read -r metrics source font; do
    "$ROOT/tex-metrics" "$WORK/$source" "$WORK/metrics/$metrics" $font
    insert "$WORK/metrics/$metrics"
  done < "$ROOT/metrics"
}

insert_our_files() {
  local name
  for name in demo.tex math.tex compile-tex.cm; do
    tr '\n' '\r' < "$ROOT/$name" > "$WORK/$name"
    insert "$WORK/$name"
  done
}

build_diablo44_tools
format_pack_with_os "$WORK/pack"
insert_mesa_compiler
insert_empress
insert_tex_sources
insert_metrics
insert_our_files
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
