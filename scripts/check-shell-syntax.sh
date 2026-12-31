#!/usr/bin/env bash
# Build gate: every tracked shell script parses under `bash -n`.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
status=0
while IFS= read -r -d '' f; do
  [ -f "$f" ] || continue
  bash -n "$f" || { echo "syntax error: $f" >&2; status=1; }
done < <(git ls-files -z -- '*.sh')
exit $status
