#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="5645bce9e43ab3f96f1af7883b9ac24f602dbd70a0257bdb0ce70d02f4b0c588"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-crumple-pack.sh" "${SANDBOX}/crumple.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/crumple.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-crumple-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-crumple-pack downloads what it needs and builds the same pack every time"
