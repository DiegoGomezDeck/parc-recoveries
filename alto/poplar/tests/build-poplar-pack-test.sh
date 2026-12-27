#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
EXPECTED="1d5510bb823824eccb2bc321293973586cda7eee5c6d640fe452c86503d399d0"

trap 'rm -rf "${SANDBOX}"' EXIT

useALocaleThatMixesCapitalsAndSmallLetters() {
   export LC_ALL="en_US.UTF-8"
   if ! mixesCapitalsAndSmallLetters; then
      mkdir -p "${SANDBOX}/locales"
      localedef -i en_US -f UTF-8 "${SANDBOX}/locales/${LC_ALL}"
      export LOCPATH="${SANDBOX}/locales"
   fi
   if ! mixesCapitalsAndSmallLetters; then
      echo "FAILED: this computer has no locale ${LC_ALL} that puts a before B"
      exit 1
   fi
}

mixesCapitalsAndSmallLetters() {
   mkdir -p "${SANDBOX}/names"
   touch "${SANDBOX}/names/a" "${SANDBOX}/names/B"
   [ "$(cd "${SANDBOX}/names" && bash -c 'echo *' 2> /dev/null)" == "a B" ]
}

useALocaleThatMixesCapitalsAndSmallLetters

"${ROOT}/build-poplar-pack.sh" "${SANDBOX}/poplar.dsk44"
BUILT="$(shasum -a 256 "${SANDBOX}/poplar.dsk44" | cut -d ' ' -f 1)"
if [ "${BUILT}" != "${EXPECTED}" ]; then
   echo "FAILED: build-poplar-pack builds a pack with sha256 ${BUILT}, not ${EXPECTED}"
   exit 1
fi
echo "ok: build-poplar-pack downloads what it needs and builds the same pack every time, also in a locale that puts a before B"
