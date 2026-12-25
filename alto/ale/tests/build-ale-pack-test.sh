#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="66d235f0f1ac2e805ea57556d3a2b68f8d5b8dc2a00654f85e0d01b3458db9ee"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-ale-pack.sh" "${SANDBOX}/ale.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/ale.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-ale-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-ale-pack downloads what it needs and builds the same pack every time"
