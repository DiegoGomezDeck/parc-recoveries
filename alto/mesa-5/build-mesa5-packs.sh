#!/usr/bin/env bash
# Usage: ./build-mesa5-packs.sh [folder]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo44.sh"
trap 'rm -rf "$WORK"' EXIT

readonly FOLDER="${1:-.}"
readonly COPYDISK_URL="https://xeroxalto.computerhistory.org/Indigo/BasicDisks/Mesa5.bfs!1"
readonly COPYDISK_SHA256="740f9b92d1b2f1727aff49f8c3fbd6976d63d5324fa72a75108ef0f893130ff8"
readonly DRIVE0_SHA256="dd939a44330f758e5a2f3c25e7a9dbe9ce8958443e6fbcc8374da037160059c9"
readonly DRIVE1_SHA256="391225f78d3d2aa95000d0067e7e534b1d3b03bcac0f123d1247ad32d8c63902"

fetch_palo
build_par par-diablo44 406 12
download "$COPYDISK_URL" "$WORK/mesa5.bfs" "$COPYDISK_SHA256"
"$ROOT/split-two-drive-copydisk" "$WORK/mesa5.bfs" "$WORK/drive0" "$WORK/drive1"
"$WORK/par-diablo44" -1 "$WORK/drive0" -2 "$WORK/drive1" -ibfs -wfp -rw > "$WORK/par.log"
deliver_pack "$WORK/drive0" "$DRIVE0_SHA256" "$FOLDER/mesa5-dp0.dsk44"
deliver_pack "$WORK/drive1" "$DRIVE1_SHA256" "$FOLDER/mesa5-dp1.dsk44"
