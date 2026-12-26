#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="80cd375791288244bf7b118028399245dfd45370a543cbcde9f75e99bc9918e2"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-simmos-pack.sh" "${SANDBOX}/simmos.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/simmos.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-simmos-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-simmos-pack downloads what it needs and builds the same pack every time"
