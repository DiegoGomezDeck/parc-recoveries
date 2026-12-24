#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"

trap 'rm -rf "${SANDBOX}"' EXIT

expectPack() {
   local built
   built="$(shasum -a 256 "${SANDBOX}/$1" | cut -d ' ' -f 1)"
   if [ "${built}" != "$2" ]; then
      echo "FAILED: build-mesa5-packs builds $1 with sha256 ${built}, not $2"
      exit 1
   fi
}

"${ROOT}/build-mesa5-packs.sh" "${SANDBOX}"
expectPack mesa5-dp0.dsk44 dd939a44330f758e5a2f3c25e7a9dbe9ce8958443e6fbcc8374da037160059c9
expectPack mesa5-dp1.dsk44 391225f78d3d2aa95000d0067e7e534b1d3b03bcac0f123d1247ad32d8c63902
echo "ok: build-mesa5-packs downloads what it needs and builds the same two packs every time"
