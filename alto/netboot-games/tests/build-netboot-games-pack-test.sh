#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="c7dbbfbd3bb66ca68988885e52a980eddd3319b921c589e7fa08e7d91dfa3786"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-netboot-games-pack.sh" "${SANDBOX}/netboot-games.dsk44"
BUILT="$(shasum -a 256 "${SANDBOX}/netboot-games.dsk44" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-netboot-games-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-netboot-games-pack downloads what it needs and builds the same pack every time"
