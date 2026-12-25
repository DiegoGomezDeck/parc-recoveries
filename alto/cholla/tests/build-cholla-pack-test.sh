#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="6c68c76f940a7bc19cc320404a577df7e65c2dec59a2661c9f29e82db8569ee9"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-cholla-pack.sh" "${SANDBOX}/cholla.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/cholla.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-cholla-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-cholla-pack downloads what it needs and builds the same pack every time"
