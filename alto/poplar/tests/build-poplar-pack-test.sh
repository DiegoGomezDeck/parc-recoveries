#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="1d5510bb823824eccb2bc321293973586cda7eee5c6d640fe452c86503d399d0"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-poplar-pack.sh" "${SANDBOX}/poplar.dsk44"
BUILT="$(shasum -a 256 "${SANDBOX}/poplar.dsk44" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-poplar-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-poplar-pack downloads what it needs and builds the same pack every time"
