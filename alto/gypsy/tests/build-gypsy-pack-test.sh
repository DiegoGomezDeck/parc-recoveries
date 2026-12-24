#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="d5e07bdb40f25e96982b6c6fcfde1ff0dc799a5b63802057e07dce6523e1a814"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-gypsy-pack.sh" "${SANDBOX}/gypsy.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/gypsy.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-gypsy-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-gypsy-pack downloads what it needs and builds the same pack every time"
