#!/usr/bin/env bash
set -euo pipefail

sleep 8
cd "${HOME}/.config/conky/Gotham"
export LC_TIME=pt_BR.UTF-8
exec conky -c gotham-classic.conf
