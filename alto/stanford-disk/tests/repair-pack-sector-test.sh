#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
SECTOR_BYTES=534
BYTES_BEFORE_DATA=22

trap 'rm -rf "${SANDBOX}"' EXIT

bytes() {
   printf "$(printf '\\x%s' "$@")"
}

filler() {
   head -c "$1" /dev/zero | tr '\0' '\252'
}

{ filler "${SECTOR_BYTES}"; filler "${BYTES_BEFORE_DATA}"; bytes 11 11 22 22 33 33 44 44; filler 504; } > "${SANDBOX}/damaged.dsk"
{ filler "${SECTOR_BYTES}"; filler "${BYTES_BEFORE_DATA}"; bytes 34 12 2a 02 34 02 44 44; filler 504; } > "${SANDBOX}/expected.dsk"
bytes 00 00 12 34 02 1c 02 26 99 99 > "${SANDBOX}/another.run"
cp "${SANDBOX}/damaged.dsk" "${SANDBOX}/original.dsk"

"${ROOT}/repair-pack-sector" "${SANDBOX}/damaged.dsk" "${SANDBOX}/repaired.dsk" 1 "${SANDBOX}/another.run" 1 3 1034=1052 1046=1064

if ! cmp "${SANDBOX}/expected.dsk" "${SANDBOX}/repaired.dsk"; then
   echo "FAILED: repair-pack-sector writes the words of another version of the file, with the statics that moved"
   exit 1
fi
echo "ok: repair-pack-sector writes the words of another version of the file, with the statics that moved"

if ! cmp "${SANDBOX}/original.dsk" "${SANDBOX}/damaged.dsk"; then
   echo "FAILED: repair-pack-sector leaves the damaged pack as it is"
   exit 1
fi
echo "ok: repair-pack-sector leaves the damaged pack as it is"

if "${ROOT}/repair-pack-sector" "${SANDBOX}/damaged.dsk" "${SANDBOX}/short.dsk" 1 "${SANDBOX}/another.run" 4 3 2> /dev/null; then
   echo "FAILED: repair-pack-sector fails when the other version of the file has not all the words"
   exit 1
fi
echo "ok: repair-pack-sector fails when the other version of the file has not all the words"
