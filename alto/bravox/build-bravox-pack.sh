#!/usr/bin/env bash
# Usage: ./build-bravox-pack.sh [bravox.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-bravox.dsk}"
readonly COPYDISK_URL="https://xeroxparcarchive.computerhistory.org/indigo/basicdisks/BravoX.BFS!2"
readonly COPYDISK_SHA256="12f105abd71b7d20ebd99c2c8d7096d85e672f8cd8c04a101cb232abce79e9a2"
readonly PACK_SHA256="1246017b2e67e2e838eb366fb6943a9339b902c05a58ff85feeb91c24c662434"

fetch_palo
build_par par-diablo31 203 12
download "$COPYDISK_URL" "$WORK/pack" "$COPYDISK_SHA256"
"$WORK/par-diablo31" -1 "$WORK/pack" -ibfs -wfp -rw > "$WORK/par.log"
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
