#!/usr/bin/env bash
set -euo pipefail
bank_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$bank_dir"
if [[ ! -x .venv/bin/python ]]; then
    "${PYTHON:-python3}" -m venv .venv
fi
if [[ -n "${QBANK_TOOLKIT:-}" ]]; then
    .venv/bin/python -m pip install -e "$QBANK_TOOLKIT"
elif [[ -f ../../question-bank-toolkit/pyproject.toml ]]; then
    .venv/bin/python -m pip install -r requirements.txt
else
    printf '请将 question-bank-toolkit 放在当前仓库同级，或设置 QBANK_TOOLKIT 指向工具仓库。\n' >&2
    exit 1
fi
.venv/bin/python -m pip check
