#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="9f875640561f9b785c8964a53b18d8dc1616fbcc111439178c1eb6b8fb807778"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-laurel-jam-pack.sh" "${SANDBOX}/laurel-jam.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/laurel-jam.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-laurel-jam-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-laurel-jam-pack downloads what it needs and builds the same pack every time"
