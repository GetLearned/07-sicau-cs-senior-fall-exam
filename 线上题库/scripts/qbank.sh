#!/usr/bin/env bash
set -euo pipefail
bank_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if [[ ! -x "$bank_dir/.venv/bin/qbank" ]]; then
    printf '请先执行 bash %q\n' "$bank_dir/scripts/setup.sh" >&2
    exit 1
fi
exec "$bank_dir/.venv/bin/qbank" --root "$bank_dir/.." "$@"
