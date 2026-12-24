#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="978a4af555d592db71596b5f7984892050dd63a041bca8914183957ef6bd316a"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-fred-pack.sh" "${SANDBOX}/fred.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/fred.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-fred-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-fred-pack downloads what it needs and builds the same pack every time"
