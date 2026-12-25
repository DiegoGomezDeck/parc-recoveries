#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SANDBOX="$(mktemp -d)"

trap 'rm -rf "${SANDBOX}"' EXIT

printf '*start*\nSubject: One\n*start*\nTube: {number}\n' > "${SANDBOX}/messages.txt"
printf 'Tube: 3\r' > "${SANDBOX}/ending"
printf '*start*\r00037 00024 US \rSubject: One\r*start*\r00047 00024 US \rTube: \001number\002\rTube: 3\r' > "${SANDBOX}/expected"

"${ROOT}/laurel-mail-file" "${SANDBOX}/messages.txt" "${SANDBOX}/built" "${SANDBOX}/ending"
if ! cmp "${SANDBOX}/expected" "${SANDBOX}/built"; then
   echo "FAILED: laurel-mail-file does not write the messages as Laurel keeps them"
   exit 1
fi
echo "ok: laurel-mail-file writes each message with its length, its fields and the ending"
