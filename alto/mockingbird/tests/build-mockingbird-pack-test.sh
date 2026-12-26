#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="539aa10de8d2cff90791dc03de85753f3e5c7533a729aa2b2f95468b898534d4"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-mockingbird-pack.sh" "${SANDBOX}/mockingbird.dsk44"
BUILT="$(shasum -a 256 "${SANDBOX}/mockingbird.dsk44" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-mockingbird-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-mockingbird-pack downloads what it needs and builds the same pack every time"
