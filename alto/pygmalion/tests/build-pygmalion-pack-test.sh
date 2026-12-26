#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="54fd3b176e446f9718b58c4281d95b695282de1f0a4dac5f9d30463c85d0ea0d"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-pygmalion-pack.sh" "${SANDBOX}/pygmalion.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/pygmalion.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-pygmalion-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-pygmalion-pack downloads what it needs and builds the same pack every time"
