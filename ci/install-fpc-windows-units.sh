#!/bin/bash

## Copyright (C) 2026 - 2026 ENCRYPTED SUPPORT LLC <adrelanos@whonix.org>
## See the file COPYING for copying conditions.

## AI-Assisted

## CI helper: install the Free Pascal units for Windows from Debian trixie.

set -o errexit
set -o nounset
set -o pipefail
set -o errtrace
shopt -s inherit_errexit
shopt -s shift_verbose
export LC_ALL=C

if [ "${CI:-}" != "true" ]; then
  printf '%s\n' "$0: error: this script must run with CI=true." >&2
  exit 1
fi

printf '%s\n' \
  'Types: deb' \
  'URIs: https://deb.debian.org/debian' \
  'Suites: trixie' \
  'Components: main' \
  'Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg' \
  > /etc/apt/sources.list.d/trixie.sources

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install --yes --no-install-recommends \
  fp-units-win-base fp-units-win-rtl fp-units-win-fcl fp-units-win-misc
