#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-mouse-pointers.sh" "${SANDBOX}"
python3 "${ROOT}/../shared/assert-same-picture.py" "${ROOT}/images/mouse-pointers.png" "${SANDBOX}/mouse-pointers.png"
