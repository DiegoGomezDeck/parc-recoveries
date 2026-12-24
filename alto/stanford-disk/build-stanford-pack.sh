#!/usr/bin/env bash
# Usage: ./build-stanford-pack.sh [stanford.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly PACK="${1:-stanford.dsk}"
readonly WORK="$(mktemp -d)"
readonly ALTO_FILES_COMMIT="04de73a891b9ff0d2f9b8d4824d3349e50c86ca5"
readonly DAMAGED_PACK_URL="https://raw.githubusercontent.com/hsnaves/alto_files/$ALTO_FILES_COMMIT/bitsavers/disk_images/stancsl.dsk.Z"
readonly DAMAGED_PACK_SHA256="bea28292ec6bdb6ad45e7af6853d5310876377e7b69c49a9cd6d4e36429e7237"
readonly OTHER_EXECUTIVE_URL="https://xeroxalto.computerhistory.org/_cd8_/alto/executive.run!12"
readonly OTHER_EXECUTIVE_SHA256="44a9935c72e84927af37961a93fb6545c5c682d99b5defe1ee0ba09c85338265"
readonly PACK_SHA256="6b81efd55b058b1ba23f8623cce4d16f20e28e0ab3e2482969299adcb5d11d39"
readonly DAMAGED_SECTOR="42"
readonly FIRST_WORD_IN_OTHER_EXECUTIVE="3244"
readonly DAMAGED_WORDS="106"
readonly MOVED_STATICS="1034=1052 1046=1064 1121=1132"

trap 'rm -rf "$WORK"' EXIT

download() {
  curl -f -s -S -L --retry 3 -o "$2" "$1"
}

verify() {
  if [ "$(shasum -a 256 "$1" | cut -d ' ' -f 1)" != "$2" ]; then
    echo "$1 does not have the expected sha256 $2" >&2
    return 1
  fi
}

download "$DAMAGED_PACK_URL" "$WORK/damaged.dsk.Z"
gzip -d -c < "$WORK/damaged.dsk.Z" > "$WORK/damaged.dsk"
verify "$WORK/damaged.dsk" "$DAMAGED_PACK_SHA256"
download "$OTHER_EXECUTIVE_URL" "$WORK/executive.run"
verify "$WORK/executive.run" "$OTHER_EXECUTIVE_SHA256"
"$ROOT/repair-pack-sector" "$WORK/damaged.dsk" "$WORK/stanford.dsk" "$DAMAGED_SECTOR" \
  "$WORK/executive.run" "$FIRST_WORD_IN_OTHER_EXECUTIVE" "$DAMAGED_WORDS" $MOVED_STATICS
verify "$WORK/stanford.dsk" "$PACK_SHA256"
cp "$WORK/stanford.dsk" "$PACK"
echo "built $PACK"
