#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

expect() {
   local name="$1" expected="$2" actual="$3"
   if [ "${actual}" != "${expected}" ]; then
      echo "FAILED: ${name}: expected ${expected}, not ${actual}"
      exit 1
   fi
   echo "ok: ${name}"
}

shown() {
   "${ROOT}/encode-expressions" /dev/stdin | tr '\r\036\023' '|#$'
}

expect "a mark after each expression, which blank lines separate" "mem 109 _ 0#||initall#||" "$(printf 'mem 109 ← 0\n\ninitall\n' | shown)"
expect "an expression can take several lines" 'f$ body _ "|  (IF)#||' "$(printf "f's body ← ☞\n  (IF)\n" | shown)"
