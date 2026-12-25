#!/usr/bin/env bash
# Usage: ./build-ifs-pack.sh [ifs.dsk]

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-ifs.dsk}"
readonly COPYDISK_URL="https://xeroxalto.computerhistory.org/Indigo/BasicDisks/IFS.BFS!3"
readonly COPYDISK_SHA256="ba9ec7a4cb201e3b17354b98aacd09e94c3524fa418eca9b986b0a779cdf3a74"
readonly PACK_SHA256="edc867a3442927baa23add347795526aab1593a94c6babd3fd971d8e2c69ca8b"

fetch_palo
build_par par-diablo31 203 12
download "$COPYDISK_URL" "$WORK/ifs" "$COPYDISK_SHA256"
"$WORK/par-diablo31" -1 "$WORK/ifs" -ibfs -wfp -rw > "$WORK/read.log"
deliver_pack "$WORK/ifs" "$PACK_SHA256" "$PACK"
