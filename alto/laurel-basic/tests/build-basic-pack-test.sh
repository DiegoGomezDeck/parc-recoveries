#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="ada07beebe6dd42c196ff5630829467762ecef8919618f0166bc13fd191f13d5"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-basic-pack.sh" "${SANDBOX}/basic.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/basic.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-basic-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-basic-pack downloads what it needs and builds the same pack every time"
