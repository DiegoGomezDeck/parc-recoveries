#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="6ed140ee66e317ea046af3ba271bf723ef3565ba2fcf58ca0927f4e0dd36b6eb"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-beads-pack.sh" "${SANDBOX}/beads.dsk44"
BUILT="$(shasum -a 256 "${SANDBOX}/beads.dsk44" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-beads-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-beads-pack downloads what it needs and builds the same pack every time"
