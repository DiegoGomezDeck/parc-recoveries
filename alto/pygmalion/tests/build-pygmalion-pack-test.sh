#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="0a2f7c29549450fc03e38da3ee6502f399263b35b6461da8841e698d5856e0e9"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-pygmalion-pack.sh" "${SANDBOX}/pygmalion.dsk"
BUILT="$(shasum -a 256 "${SANDBOX}/pygmalion.dsk" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-pygmalion-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-pygmalion-pack downloads what it needs and builds the same pack every time"
