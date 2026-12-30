#!/usr/bin/env bash
set -euo pipefail
here="$(dirname "${BASH_SOURCE[0]}")"
if [[ $# -eq 0 || "$1" == -* && "$1" != --all && "$1" != --all-subjects ]]; then
    set -- --all "$@"
fi
exec bash "$here/qbank.sh" validate "$@"
