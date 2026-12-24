#!/usr/bin/env bash
# Usage: ./build-netboot-games-pack.sh [netboot-games.dsk44]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo44.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-netboot-games.dsk44}"
readonly GAMES_URL="$ALTO_FILES_URL/bitsavers/Alto_Netboot_Files.zip"
readonly GAMES_SHA256="92bba1fbaab054990e92190f3390f1dd065b08e2bf5c2ab471c3a2f16c8f9fa2"
readonly PACK_SHA256="c7dbbfbd3bb66ca68988885e52a980eddd3319b921c589e7fa08e7d91dfa3786"

insert_games() {
  local number name
  while read -r number name; do
    unzip -p "$WORK/games.zip" "Alto_Netboot_Files/$number.Boot" > "$WORK/$name"
    insert_file "$WORK/pack" "$WORK/$name" "$name."
  done < "$ROOT/games"
}

build_diablo44_tools
download "$GAMES_URL" "$WORK/games.zip" "$GAMES_SHA256"
format_pack_with_os "$WORK/pack"
insert_games
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
