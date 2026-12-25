#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
HEADER_WORDS=1024
ROWS=100
COLUMNS=30

trap 'rm -rf "${SANDBOX}"' EXIT

word_at() {
   od -A n -t u1 -j $(( ($1) * 2 )) -N 2 "${SANDBOX}/surface" | awk '{ word = $1 * 256 + $2; print (word > 32767 ? word - 65536 : word) }'
}

fail() {
   echo "FAILED: $1"
   exit 1
}

"${ROOT}/write-surface" "${SANDBOX}/surface"
[ "$(wc -c < "${SANDBOX}/surface")" -eq $(( (HEADER_WORDS + ROWS * COLUMNS) * 2 )) ] || fail "the file does not have the size that ViewData expects"
CORNER="$(word_at HEADER_WORDS)"
PEAK="$(word_at "HEADER_WORDS + (ROWS / 2) * COLUMNS + COLUMNS / 2")"
[ "${PEAK}" -gt $(( CORNER + 1500 )) ] || fail "the peak, ${PEAK}, is not above the corner, ${CORNER}"
echo "ok: write-surface writes a peak in the middle of the table that ViewData expects"
