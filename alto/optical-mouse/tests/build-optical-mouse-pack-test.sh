#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="09eec86f6002f8bdd96be6c2603837413fbea6073477fd8479947bdb26f9f2eb"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-optical-mouse-pack.sh" "${SANDBOX}/optical-mouse.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/optical-mouse.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-optical-mouse-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-optical-mouse-pack downloads what it needs and builds the same pack every time"
