#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="f466fb5a8b575a123aa65e415441b778dd3dbea3d95709b9eb51d4bf13d9ab47"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-pygmalion-pack.sh" "${SANDBOX}/pygmalion.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/pygmalion.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-pygmalion-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-pygmalion-pack downloads what it needs and builds the same pack every time"
