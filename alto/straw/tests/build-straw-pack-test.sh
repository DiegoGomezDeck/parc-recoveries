#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="c44766f3510c86e9e691637522a91c2f085f8bc41b327ff52f054e0106440fec"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-straw-pack.sh" "${SANDBOX}/straw.dsk44"
BUILT="$(shasum -a 256 "${SANDBOX}/straw.dsk44" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-straw-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-straw-pack downloads what it needs and builds the same pack every time"
