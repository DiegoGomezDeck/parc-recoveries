#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="83f2b7ea93f2f52b73c0e682f7c0a0ff861ef7ea9369c4e4d359821f536b1e88"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-mesa6-pack.sh" "${SANDBOX}/mesa6.dsk44"
BUILT="$(shasum -a 256 "${SANDBOX}/mesa6.dsk44" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-mesa6-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-mesa6-pack downloads what it needs and builds the same pack every time"
