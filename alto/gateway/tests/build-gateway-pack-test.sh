#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="31250fc39ee450d688c4b0ed3500c1112290d1b8a8a906e22fd803c601aa9e24"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-gateway-pack.sh" "${SANDBOX}/gateway.dsk44"
BUILT="$(shasum -a 256 "${SANDBOX}/gateway.dsk44" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-gateway-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-gateway-pack downloads what it needs and builds the same pack every time"
