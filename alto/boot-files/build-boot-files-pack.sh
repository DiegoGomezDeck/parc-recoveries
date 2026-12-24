#!/usr/bin/env bash
# Usage: ./build-boot-files-pack.sh [alto-boots.dsk44]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo44.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-alto-boots.dsk44}"
readonly PACK_SHA256="c84eb5a68aa191c20f78fa84300fb62c4d2b1d0da211fefecf144b634d9c22e7"

insert_boot_files() {
  local url name sha256
  while read -r url name sha256; do
    download "$url" "$WORK/$name" "$sha256"
    insert_file "$WORK/pack" "$WORK/$name" "$name."
  done < "$ROOT/boot-files"
}

build_diablo44_tools
format_pack_with_os "$WORK/pack"
insert_boot_files
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
