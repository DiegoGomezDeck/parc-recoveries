#!/usr/bin/env bash
# Usage: ./build-proofreader-pack.sh [proofreader.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-proofreader.dsk}"
readonly COPYDISK_URL="https://xeroxparcarchive.computerhistory.org/indigo/basicdisks/ProofReader.BFS!12"
readonly COPYDISK_SHA256="4b9429c450d4a19d1ae6f42010d7eed9c3f9472eb83e84541f90884b9acce1cd"
readonly PACK_SHA256="3a99fec6e7855a17ed771c82e570d2ec3213c831aa4bc12f081e1d858ac5e4b4"

fetch_palo
build_par par-diablo31 203 12
download "$COPYDISK_URL" "$WORK/pack" "$COPYDISK_SHA256"
"$WORK/par-diablo31" -1 "$WORK/pack" -ibfs -wfp -rw > "$WORK/par.log"
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
