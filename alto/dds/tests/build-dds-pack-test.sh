#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="1bdccd5127072957ea784bbdb16855376f71f7d88c2eb7335f5c6af2f45a5062"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-dds-pack.sh" "${SANDBOX}/dds.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/dds.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-dds-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-dds-pack downloads what it needs and builds the same pack every time"
