#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"

trap 'rm -rf "${SANDBOX}"' EXIT

expect() {
   local name="$1" expected="$2" actual="$3"
   if [ "${actual}" != "${expected}" ]; then
      echo "FAILED: ${name}: expected ${expected}, not ${actual}"
      exit 1
   fi
   echo "ok: ${name}"
}

cat > "${SANDBOX}/listing.txt" <<'LISTING'
(GET obset ☞ DO)[4] ← ☞
  (vec)

to icon x : name sto
**rer container
  (◁'s ⇒ (⇑x ← 'it'))

to blink
  (☺ '‽')

to initworld
  (blink)

( initall )
LISTING

"${ROOT}/split-listing" "${SANDBOX}/listing.txt" "${SANDBOX}/part" icon initworld

expect "one file for each first definition" "part1.st part2.st" "$(cd "${SANDBOX}" && echo part*.st)"
expect "the characters of 1975, whole lines, and a mark after each definition" \
   'to icon x : name storer container\r  (%\023 ? (!x _ \047it\047))\036\r\rto blink\r  (@ \047#\047)\036\r\r' \
   "$(perl -pe 's/([\r\x13\x1e\x27])/$1 eq "\r" ? "\\r" : sprintf("\\%03o", ord $1)/ge' "${SANDBOX}/part1.st")"
expect "the last part ends before the call that starts the program" \
   'to initworld|  (blink)#||' "$(tr '\r\036' '|#' < "${SANDBOX}/part2.st")"

"${ROOT}/split-listing" "${ROOT}/pygmalion.txt" "${SANDBOX}/whole" icon
expect "the 89 definitions of Pygmalion, each with its mark" "89 89" \
   "$(tr '\r' '\n' < "${SANDBOX}/whole1.st" | grep -c '^to ') $(tr -c -d '\036' < "${SANDBOX}/whole1.st" | wc -c | tr -d ' ')"
