#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="6a98caa8bbe8ea2685ac17da9d50b2931d855c262e7ae9a69dfcdce5bf28eb79"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-poppy-pack.sh" "${SANDBOX}/poppy.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/poppy.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-poppy-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-poppy-pack downloads what it needs and builds the same pack every time"
