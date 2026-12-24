#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="c84eb5a68aa191c20f78fa84300fb62c4d2b1d0da211fefecf144b634d9c22e7"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-boot-files-pack.sh" "${SANDBOX}/alto-boots.dsk44"
BUILT="$(shasum -a 256 "${SANDBOX}/alto-boots.dsk44" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-boot-files-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-boot-files-pack downloads what it needs and builds the same pack every time"
