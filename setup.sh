#!/usr/bin/env bash
#
# setup.sh - create/update .venv with the exact versions in uv.lock.
#
# uv creates .venv itself (no need to activate anything first), installs this project in
# editable mode, and installs the `dev` dependency group (which includes test and docs).
#
# Usage:
#   bash setup.sh                 # project + dev group, exactly as locked
#   bash setup.sh --extra viz     # extra arguments are passed to `uv sync`
#
# After changing dependencies in pyproject.toml, run `uv lock` first; --locked refuses to
# install from a uv.lock that no longer matches pyproject.toml.

set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

command -v uv >/dev/null || {
    echo "ERROR: uv not found. Install it: https://docs.astral.sh/uv/getting-started/installation/" >&2
    exit 1
}

echo "==> Syncing .venv with uv.lock..."
uv sync --locked "$@"

echo "==> Done. Run the offline tests with: uv run pytest"
