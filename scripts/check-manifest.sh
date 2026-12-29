#!/usr/bin/env bash
# Test gate: the manifest parses as TOML.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
python3 -I -c 'import sys, tomllib; tomllib.load(open(sys.argv[1], "rb"))' .athenaeum/manifest.toml
