#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="02b4aa2d21adebafe5da52f7c95ea63b192b0adfa5678b74611e2649c090d2b7"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-jam-pack.sh" "${SANDBOX}/jam.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/jam.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-jam-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-jam-pack downloads what it needs and builds the same pack every time"
