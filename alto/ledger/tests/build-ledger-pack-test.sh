#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="bf3cabbe1cf5f8b52d1cb16a3d9beceff2d06713a0e14bd26b3d13bf4d26ebc2"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-ledger-pack.sh" "${SANDBOX}/ledger.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/ledger.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-ledger-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-ledger-pack downloads what it needs and builds the same pack every time"
