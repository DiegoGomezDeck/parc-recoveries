#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"

trap 'rm -rf "${SANDBOX}"' EXIT

words() {
   local word
   for word in "$@"; do
      printf "\\x${word:0:2}\\x${word:2:2}"
   done
}

expectDrive() {
   if ! cmp "${SANDBOX}/expected-$1.bfs" "${SANDBOX}/$1.bfs"; then
      echo "FAILED: split-two-drive-copydisk writes the copydisk of $1"
      exit 1
   fi
   echo "ok: split-two-drive-copydisk writes the copydisk of $1"
}

TWO_DRIVE_PARAMS="0007 0003 000a 0196 0002 000c 0002"
ONE_DRIVE_PARAMS="0007 0003 000a 0196 0002 000c 0001"
DRIVE0_PAGE="000e 0006 0000 0008 0000 0000 0000 0001 0064 0000 0001 0008 1234 5678"
DRIVE1_PAGE="000e 0006 0000 100a 0000 0000 0000 0001 0065 0000 0001 0018 abcd ef01"
DRIVE1_FREE_PAGE="000c 0006 0000 200a ffff ffff ffff 0000 0000 0000 0000 0000"
END_OF_TRANSFER="0002 0007"

words ${TWO_DRIVE_PARAMS} ${DRIVE0_PAGE} ${DRIVE1_PAGE} ${DRIVE1_FREE_PAGE} ${END_OF_TRANSFER} > "${SANDBOX}/two-drives.bfs"
words ${ONE_DRIVE_PARAMS} ${DRIVE0_PAGE} ${END_OF_TRANSFER} > "${SANDBOX}/expected-drive0.bfs"
words ${ONE_DRIVE_PARAMS} ${DRIVE1_PAGE} ${DRIVE1_FREE_PAGE} ${END_OF_TRANSFER} > "${SANDBOX}/expected-drive1.bfs"

"${ROOT}/split-two-drive-copydisk" "${SANDBOX}/two-drives.bfs" "${SANDBOX}/drive0.bfs" "${SANDBOX}/drive1.bfs"
expectDrive drive0
expectDrive drive1
