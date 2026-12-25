#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="5030e457e5cacaacff009cdbf956a920ccfb76d1f393549ed400151c59028c41"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-ugh-pack.sh" "${SANDBOX}/ugh.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/ugh.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-ugh-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-ugh-pack downloads what it needs and builds the same pack every time"
