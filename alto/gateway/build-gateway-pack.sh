#!/usr/bin/env bash
# Usage: ./build-gateway-pack.sh [gateway.dsk44]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo44.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-gateway.dsk44}"
readonly PACK_SHA256="31250fc39ee450d688c4b0ed3500c1112290d1b8a8a906e22fd803c601aa9e24"

insert_gateway_files() {
  local url name sha256
  while read -r url name sha256; do
    download "$url" "$WORK/$name" "$sha256"
    insert_file "$WORK/pack" "$WORK/$name" "$name."
  done < "$ROOT/gateway-files"
}

insert_mesa_files() {
  extract_from_mesa_disk RunMesa.run MesaFont.strike
  insert_file "$WORK/pack" "$WORK/RunMesa.run" RunMesa.run.
  insert_file "$WORK/pack" "$WORK/MesaFont.strike" MesaFont.strike.
  insert_file "$WORK/pack" "$WORK/MesaFont.strike" SysFont.strike.
}

insert_parameters() {
  tr '\n' '\r' < "$ROOT/NewGateway.txt" > "$WORK/NewGateway.txt"
  insert_file "$WORK/pack" "$WORK/NewGateway.txt" NewGateway.txt.
  insert_file "$WORK/pack" "$ROOT/Pup-Network.directory" Pup-Network.directory.
}

build_diablo44_tools
format_pack_with_os "$WORK/pack"
insert_gateway_files
insert_mesa_files
insert_parameters
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
