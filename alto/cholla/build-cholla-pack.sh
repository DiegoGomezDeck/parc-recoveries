#!/usr/bin/env bash
# Usage: ./build-cholla-pack.sh [cholla.dsk]

set -euo pipefail

readonly ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/../shared/diablo31.sh"
trap 'rm -rf "$WORK"' EXIT

readonly PACK="${1:-cholla.dsk}"
readonly PACK_SHA256="6c68c76f940a7bc19cc320404a577df7e65c2dec59a2661c9f29e82db8569ee9"
readonly CHOLLA_URL="https://xeroxparcarchive.computerhistory.org/cherry/cholla"

insert_program() {
  download "$CHOLLA_URL/2.0/c/Cholla.image!2" "$WORK/Cholla.image" d19f3c87fe4edf22a5d0cc3cdcfde9c9748eb52721e04719f5cadbada0010d68
  extract_from_mesa_disk RunMesa.run
  insert_in_diablo31 "$WORK/pack" "$WORK/Cholla.image" Cholla.image.
  insert_in_diablo31 "$WORK/pack" "$WORK/RunMesa.run" RunMesa.run.
}

insert_profile() {
  tr '\n' '\r' < "$ROOT/Laurel.Profile.txt" > "$WORK/Laurel.Profile"
  insert_in_diablo31 "$WORK/pack" "$WORK/Laurel.Profile" Laurel.Profile.
}

insert_mail_file() {
  local name="$1"
  shift
  "$ROOT/laurel-mail-file" "$ROOT/lot/$name.txt" "$WORK/$name.chml" "$@"
  insert_in_diablo31 "$WORK/pack" "$WORK/$name.chml" "$name.chml."
}

insert_lot() {
  download "$CHOLLA_URL/bruce/recipe/BOX.R!1" "$WORK/BOX.R" c4df2fcc26010b8ca7753a472fbb21583e3958e5cf1de2a797357ef59ea1309d
  insert_mail_file ChollaBulletinBoard
  insert_mail_file Lot1StepList
  insert_mail_file Lot1Done
  insert_mail_file FurnaceData
  insert_mail_file FurnaceSpec "$WORK/BOX.R"
}

copy_os_pack "$WORK/pack"
insert_program
insert_profile
insert_lot
deliver_pack "$WORK/pack" "$PACK_SHA256" "$PACK"
