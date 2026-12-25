#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="65e2f8bab679aa4ebf51758389b428140f5ef7aec961e4700ff7ed3f373f5e2c"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-tex-pack.sh" "${SANDBOX}/tex.dsk44"
BUILT="$(shasum -a 256 "${SANDBOX}/tex.dsk44" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-tex-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-tex-pack downloads what it needs and builds the same pack every time"
