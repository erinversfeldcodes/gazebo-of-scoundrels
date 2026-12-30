#!/usr/bin/env bash
# Format gate: no tracked text file has trailing whitespace or a missing final newline.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
status=0
while IFS= read -r -d '' f; do
  [ -f "$f" ] || continue
  grep -Iq . "$f" || continue   # skip binary and empty files
  if grep -nE '[[:space:]]+$' "$f" >/dev/null; then
    echo "trailing whitespace: $f" >&2; status=1
  fi
  if [ -n "$(tail -c 1 "$f")" ]; then
    echo "missing final newline: $f" >&2; status=1
  fi
done < <(git ls-files -z)
exit $status
