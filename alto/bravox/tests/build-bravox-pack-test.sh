#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="1246017b2e67e2e838eb366fb6943a9339b902c05a58ff85feeb91c24c662434"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-bravox-pack.sh" "${SANDBOX}/bravox.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/bravox.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-bravox-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-bravox-pack downloads what it needs and builds the same pack every time"
