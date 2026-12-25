#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="b8a50c79ba4b05df833fc49059306e16890b9acb2559a71a857a4df34d31b564"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-viewdata-pack.sh" "${SANDBOX}/viewdata.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/viewdata.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-viewdata-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-viewdata-pack downloads what it needs and builds the same pack every time"
