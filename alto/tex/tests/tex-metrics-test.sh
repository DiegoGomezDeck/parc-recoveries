#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"
FONT="${SANDBOX}/font"
METRICS="${SANDBOX}/metrics"

FAILURES=0

assertEquals() {
   if [ "$1" == "$2" ]; then
      echo "ok: $3"
   else
      echo "FAILED: $3: expected '$1', got '$2'"
      FAILURES=$((FAILURES + 1))
   fi
}

assertFails() {
   assertEquals "fails" "$([ "$1" == 0 ] && echo "succeeds" || echo "fails")" "$2"
}

assertContains() {
   assertEquals "$2" "$(grep -o -F "$2" <<< "$1" | head -n 1)" "$3"
}

trap 'rm -rf "${SANDBOX}"' EXIT

writeWords() {
   perl -e 'binmode STDOUT; print pack("n*", map { hex } @ARGV)' "$@" > "${FONT}"
}

metricsOf() {
   rm -f "${METRICS}"
   "${ROOT}/tex-metrics" "${FONT}" "${METRICS}" "$@" 2>&1
}

wordsAt() {
   perl -e 'open(my $file, "<:raw", $ARGV[0]) or die $!; local $/; my @words = unpack("n*", <$file>); print join(" ", map { sprintf("%x", $_) } @words[$ARGV[1] .. $ARGV[1] + $ARGV[2] - 1])' "${METRICS}" "$1" "$2" 2>&1
}

NAME=0
SIZE=10
COUNTS=12
X=$((20 + 2 * 0x78))
A=$((20 + 2 * 0x41))
TABLES=$((20 + 2 * 128))
FAMILY="100c 7 446 414b 4500 0 0 0 0 0 0 0"
LETTER_X="14 0 0 0 0 0 0 18"
LETTER_Y="14 8000 0 0 0 fff8 0 20"
MISSING_LETTER="0 0 0 0 0 0 0 ffff"

writeWords ${FAMILY} 3007 700 787a 161 0 0 14 0 ${LETTER_X} ${LETTER_Y} ${MISSING_LETTER}

metricsOf FAKE 0 10 roman
assertEquals "446 414b 4500 0 0 0 0 0 0 0" "$(wordsAt ${NAME} 10)" "tex-metrics names the metrics as the family in the fonts of the Dover"
assertEquals "161 100" "$(wordsAt ${SIZE} 2)" "tex-metrics gives the size in micas, the type of a roman font and its face"
assertEquals "3 2 2 1 0 0 0 7" "$(wordsAt ${COUNTS} 8)" "tex-metrics counts the entries of each table"
assertEquals "420 0 821 0 0 0" "$(wordsAt ${X} 6)" "tex-metrics points each character to its width, height and depth, and leaves out the one the Dover has not"
assertEquals "0 84 88 0 9f 0 35 0" "$(wordsAt ${TABLES} 8)" "tex-metrics turns the dots of the Dover into the micas of the Alto"
assertEquals "0 5f 2f 1f 9f 161 1f" "$(wordsAt $((TABLES + 8)) 7)" "tex-metrics ends with the slant, the space, its stretch and shrink, the height of an x, the em and the space after a period"

writeWords ${FAMILY} 5007 700 787a 161 0 0 14 0 ${LETTER_X} ${LETTER_Y} ${MISSING_LETTER}
metricsOf FAKE 0 10 roman
assertEquals "420 0 821 0 0 0" "$(wordsAt ${X} 6)" "tex-metrics reads the fonts made for the Orbit too, which have the same dimensions"

STATUS=0
OUTPUT="$(metricsOf OTHER 0 10 roman)" || STATUS=$?
assertFails "${STATUS}" "tex-metrics fails with a family that the fonts do not have"
assertContains "${OUTPUT}" "${FONT} has no OTHER" "tex-metrics names the family that the fonts do not have"

STATUS=0
OUTPUT="$(metricsOf FAKE 0 12 roman)" || STATUS=$?
assertFails "${STATUS}" "tex-metrics fails with a size that the fonts do not have"
assertContains "${OUTPUT}" "${FONT} has no FAKE of 423 micas and face 0" "tex-metrics names the size that the fonts do not have"

CHARACTER_A="110 100"
KERN_WITH_B="8042 8000"
WIDTHS="0 0 8 0"
HEIGHTS="0 0 10 0"
DEPTHS="0 0"
ITALICS="0 0"
KERNS="fffc 0"
EXTENSIONS="3000 3132"
PARAMETERS="4 0 10 0"
writeWords 0 2 41 41 2 2 1 1 1 1 1 2 0 0 a0 0 ${CHARACTER_A} ${WIDTHS} ${HEIGHTS} ${DEPTHS} ${ITALICS} ${KERN_WITH_B} ${KERNS} ${EXTENSIONS} ${PARAMETERS}

metricsOf FAKE 234 symbol
assertEquals "446 414b 4500 0 0 0 0 0 0 0 15f 3ea" "$(wordsAt ${NAME} 12)" "tex-metrics names the metrics made from those of TeX82, with their size, type and face"
assertEquals "2 2 1 1 1 1 2 2" "$(wordsAt ${COUNTS} 8)" "tex-metrics counts the entries of the tables of TeX82"
assertEquals "420 80" "$(wordsAt ${A} 2)" "tex-metrics points a character of TeX82 to its dimensions and its ligatures"
assertEquals "0 b0 0 15f 0 0 ffa8 c280 b000 b1b2 fa 15f" "$(wordsAt ${TABLES} 12)" "tex-metrics turns the tables of TeX82 into micas, with the kerns before the ligatures"

exit "${FAILURES}"
