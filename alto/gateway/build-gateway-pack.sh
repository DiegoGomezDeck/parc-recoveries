#!/usr/bin/env bash
# Usage: ./build-gateway-pack.sh [gateway.dsk44]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo44.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-gateway.dsk44}"
readonly MESA_COPYDISK_URL="https://xeroxalto.computerhistory.org/Indigo/BasicDisks/MesaProg.BFS!12"
readonly MESA_COPYDISK_SHA256="f9eea0906468bee1b2241656cc74c42e77936641bb404e9b6b49ba4727d777a3"
readonly PACK_SHA256="d8265d42226901c39db785f5d7857cd63d263cb5b1eb1521fed05a9a371703b6"

insert_gateway_files() {
  local url name sha256
  while read -r url name sha256; do
    download "$url" "$WORK/$name" "$sha256"
    insert_file "$WORK/pack" "$WORK/$name" "$name."
  done < "$ROOT/gateway-files"
}

insert_mesa_files() {
  download "$MESA_COPYDISK_URL" "$WORK/mesa-prog" "$MESA_COPYDISK_SHA256"
  "$WORK/par-diablo31" -1 "$WORK/mesa-prog" -ibfs -wfp -rw > "$WORK/read.log"
  "$WORK/par-diablo31" -1 "$WORK/mesa-prog" -e RunMesa.run. "$WORK/RunMesa.run" >> "$WORK/par.log"
  "$WORK/par-diablo31" -1 "$WORK/mesa-prog" -e MesaFont.strike. "$WORK/MesaFont.strike" >> "$WORK/par.log"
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
