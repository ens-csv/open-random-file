#!/usr/bin/env bash
# open-random-file.sh — open a random file in Firefox, NUL-safe

set -euo pipefail

# find produces NUL-separated filenames, shuf -z picks one, xargs -0 runs firefox directly
if ! find . -type f -print0 | shuf -z -n 1 | xargs -0 -r firefox; then
  echo "No files found or failed to open file." >&2
  exit 1
fi

