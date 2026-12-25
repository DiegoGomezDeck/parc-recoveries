#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="5ed4c013556b1f64bee46853e911131159d7340e1555c6a9d6f62f9f5754837a"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-menuedit-pack.sh" "${SANDBOX}/menuedit.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/menuedit.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-menuedit-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-menuedit-pack downloads what it needs and builds the same pack every time"
