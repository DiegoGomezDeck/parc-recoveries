#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"

trap 'rm -rf "${SANDBOX}"' EXIT

"${ROOT}/build-font-wallpapers.sh" "${SANDBOX}"
for WALLPAPER in big words names everything; do
   python3 "${ROOT}/../shared/assert-same-picture.py" "${ROOT}/images/${WALLPAPER}.png" "${SANDBOX}/${WALLPAPER}.png"
done
