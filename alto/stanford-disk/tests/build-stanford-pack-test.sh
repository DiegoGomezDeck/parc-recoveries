#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="6b81efd55b058b1ba23f8623cce4d16f20e28e0ab3e2482969299adcb5d11d39"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-stanford-pack.sh" "${SANDBOX}/stanford.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/stanford.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-stanford-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-stanford-pack downloads the damaged pack and repairs its Executive"
