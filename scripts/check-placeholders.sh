#!/usr/bin/env bash
set -euo pipefail

target_file="$(dirname "$0")/../home"

if rg -n "example\.com|yourhandle" "$target_file"; then
  echo "Placeholder content found in $target_file" >&2
  exit 1
fi

echo "No placeholder content found."
