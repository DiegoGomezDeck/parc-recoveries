#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
source "${ROOT}/../shared/diablo31.sh"

trap 'rm -rf "${SANDBOX}" "${WORK}"' EXIT

copy_os_pack "${SANDBOX}/pack.dsk"
if (cd "${SANDBOX}" && "${ROOT}/draw-chip.sh" pack.dsk 2> /dev/null); then
   echo "FAILED: draw-chip fails when SIF has not written the chip on the pack"
   exit 1
fi
echo "ok: draw-chip fails when SIF has not written the chip on the pack"

printf 'DS 1 1 1;\rL NM; B L 40 W 40 C 20,20;\rDF;\rC 1;\rEnd\r' > "${SANDBOX}/expected.cif"
insert_in_diablo31 "${SANDBOX}/pack.dsk" "${SANDBOX}/expected.cif" NewMouseRev3.CIF.
(cd "${SANDBOX}" && "${ROOT}/draw-chip.sh" pack.dsk)
if ! cmp "${SANDBOX}/expected.cif" "${SANDBOX}/optical-mouse.cif"; then
   echo "FAILED: draw-chip takes the CIF file out of the pack"
   exit 1
fi
echo "ok: draw-chip takes the CIF file out of the pack"

for picture in black-and-white color; do
   if [ ! -s "${SANDBOX}/optical-mouse-${picture}.png" ]; then
      echo "FAILED: draw-chip draws the picture in ${picture}"
      exit 1
   fi
   echo "ok: draw-chip draws the picture in ${picture}"
done
