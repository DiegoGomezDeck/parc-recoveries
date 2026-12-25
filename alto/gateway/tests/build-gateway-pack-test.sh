#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="d8265d42226901c39db785f5d7857cd63d263cb5b1eb1521fed05a9a371703b6"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-gateway-pack.sh" "${SANDBOX}/gateway.dsk44"
BUILT="$(shasum -a 256 "${SANDBOX}/gateway.dsk44" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-gateway-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-gateway-pack downloads what it needs and builds the same pack every time"
