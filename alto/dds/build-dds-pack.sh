#!/usr/bin/env bash
# Usage: ./build-dds-pack.sh [dds.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-dds.dsk}"
readonly PACK_SHA256="1bdccd5127072957ea784bbdb16855376f71f7d88c2eb7335f5c6af2f45a5062"

copy_os_pack "$WORK/pack"
insert_downloads "$WORK/pack" "$ROOT/dds-files"
insert_text "$WORK/pack" "$ROOT/user.txt" user.cm
insert_text "$WORK/pack" "$ROOT/picnic.txt" Picnic.memo
insert_text "$WORK/pack" "$ROOT/mouse.txt" Mouse.memo
insert_text "$WORK/pack" "$ROOT/garden.txt" Garden.memo
insert_text "$WORK/pack" "$ROOT/garden-old.txt" Garden-old.memo
insert_text "$WORK/pack" "$ROOT/bread.txt" Bread.recipe
insert_text "$WORK/pack" "$ROOT/soup.txt" Soup.recipe
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
