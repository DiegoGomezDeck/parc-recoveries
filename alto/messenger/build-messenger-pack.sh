#!/usr/bin/env bash
# Usage: ./build-messenger-pack.sh [messenger.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-messenger.dsk}"
readonly PACK_SHA256="26fcfb22aaa611a14865cff2464e72745c78df703df9529250f3a8eaf0d4395c"
readonly DIAG_PACK_SHA256="9b6fd1174081e14557280c77a5bbc7112b6a27ac01e7c8de26242a88e85e57ef"
readonly MESSENGER_URL="https://xeroxalto.computerhistory.org/Io/Murray/Messenger.boot!1"
readonly MESSENGER_SHA256="fb20928b6e3cb5a96ecb7a45257af08c74947a98d9dc40afd9f3ec829cf5449b"
readonly NETBOOT_URL="$ALTO_FILES_URL/bitsavers/Alto_Netboot_Files.zip"
readonly NETBOOT_SHA256="92bba1fbaab054990e92190f3390f1dd065b08e2bf5c2ab471c3a2f16c8f9fa2"

copy_diag_pack() {
  fetch_palo
  build_par par-diablo31 203 12
  download "$ALTO_FILES_URL/disks/good/diag.dsk" "$1" "$DIAG_PACK_SHA256"
}

insert_messenger() {
  download "$MESSENGER_URL" "$WORK/Messenger.boot" "$MESSENGER_SHA256"
  insert_in_diablo31 "$1" "$WORK/Messenger.boot" Messenger.boot.
}

insert_easter_dmt() {
  download "$NETBOOT_URL" "$WORK/netboot.zip" "$NETBOOT_SHA256"
  unzip -p "$WORK/netboot.zip" Alto_Netboot_Files/1000.Boot > "$WORK/DMT.BOOT"
  insert_in_diablo31 "$1" "$WORK/DMT.BOOT" DMT.BOOT.
}

copy_diag_pack "$WORK/pack"
insert_messenger "$WORK/pack"
insert_easter_dmt "$WORK/pack"
insert_text "$WORK/pack" "$ROOT/user.txt" user.cm
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
