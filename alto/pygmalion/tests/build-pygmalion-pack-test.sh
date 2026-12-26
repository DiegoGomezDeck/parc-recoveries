#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="c68917e9371524b628ca642fe5c71fb1bb41b4816526e979c8bd1c46b5716289"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-pygmalion-pack.sh" "${SANDBOX}/pygmalion.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/pygmalion.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-pygmalion-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-pygmalion-pack downloads what it needs and builds the same pack every time"
