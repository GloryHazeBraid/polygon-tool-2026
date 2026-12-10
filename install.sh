#!/bin/sh
set -eu
python -m venv .venv
. .venv/bin/activate
pip install -e .
echo installed polygon-tool-2026
# r9h7-d9e6
