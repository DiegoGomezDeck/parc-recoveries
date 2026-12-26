#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"

trap 'rm -rf "${SANDBOX}"' EXIT

cp "${ROOT}/pygmalion.txt" "${SANDBOX}/listing.txt"
patch --quiet "${SANDBOX}/listing.txt" "${ROOT}/patches/pygmalion.txt.patch"
"${ROOT}/split-listing" "${SANDBOX}/listing.txt" "${SANDBOX}/whole" penup

definitions="$(tr '\r' '\n' < "${SANDBOX}/whole1.st" | grep -c '^to ')"
if [ "${definitions}" != 98 ]; then
   echo "FAILED: the patched listing has ${definitions} definitions, not the 89 of Pygmalion and 9 of ours"
   exit 1
fi
echo "ok: the patch applies to the listing, and adds the 9 functions that it lacked"
