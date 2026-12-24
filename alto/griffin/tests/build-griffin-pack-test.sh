#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="31d65ed5a369641232caa09fd71471cf60343d5048b3cbf2b36761043aa52322"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-griffin-pack.sh" "${SANDBOX}/griffin.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/griffin.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-griffin-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-griffin-pack downloads what it needs and builds the same pack every time"
