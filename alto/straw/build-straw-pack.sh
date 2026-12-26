#!/usr/bin/env bash
# Usage: ./build-straw-pack.sh [straw.dsk44]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo44.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-straw.dsk44}"
readonly PACK_SHA256="c44766f3510c86e9e691637522a91c2f085f8bc41b327ff52f054e0106440fec"

build_diablo44_tools
format_pack_with_os "$WORK/pack"
insert_mesa_files "$ROOT/mesa-files"
insert_sources "$ROOT/straw-files" "$ROOT/patches"
for name in AltoBlt AltoBltImpl LongFSP RealConvert RealConvertImpl; do
  insert_text "$ROOT/sources/$name.mesa"
done
insert_text "$ROOT/compile-straw.cm"
insert "$ROOT/sphere.press"
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
