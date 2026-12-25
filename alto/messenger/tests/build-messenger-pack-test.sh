#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="26fcfb22aaa611a14865cff2464e72745c78df703df9529250f3a8eaf0d4395c"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-messenger-pack.sh" "${SANDBOX}/messenger.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/messenger.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-messenger-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-messenger-pack downloads what it needs and builds the same pack every time"
