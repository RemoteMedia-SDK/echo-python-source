#!/usr/bin/env bash
# Run the Python source-load smoke test. cd into this directory so the
# manifest's relative plugin spec (".") resolves to the right place.
set -euo pipefail

cd "$(dirname "$0")"
REPO_ROOT="$(cd ../.. && pwd)"

# REMOTEMEDIA_PYTHON_SRC tells env_manager where to find the runner's
# `remotemedia` package to install into the per-plugin venv. Same as
# the cdylib path — see examples/echo-python-loadable/README.md.
export REMOTEMEDIA_PYTHON_SRC="${REMOTEMEDIA_PYTHON_SRC:-$REPO_ROOT/clients/python}"

exec env PYTHONPATH="$REPO_ROOT/clients/python" python3 consume.py "$@"
