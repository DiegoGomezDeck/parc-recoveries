#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="3a99fec6e7855a17ed771c82e570d2ec3213c831aa4bc12f081e1d858ac5e4b4"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-proofreader-pack.sh" "${SANDBOX}/proofreader.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/proofreader.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-proofreader-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-proofreader-pack downloads what it needs and builds the same pack every time"
