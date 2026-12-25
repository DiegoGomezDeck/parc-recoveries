#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="edc867a3442927baa23add347795526aab1593a94c6babd3fd971d8e2c69ca8b"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-ifs-pack.sh" "${SANDBOX}/ifs.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/ifs.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-ifs-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-ifs-pack downloads what it needs and builds the same pack every time"
