#!/usr/bin/env bash
# Concatenates src/*.css into theme.css, in filename order.
#
# The numeric prefixes ARE the cascade order — 00 before 01 before 02.
# theme.css is a build artifact; edits to it are erased by the next run.

set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
src="$root/src"
out="$root/theme.css"

shopt -s nullglob
parts=("$src"/*.css)
shopt -u nullglob

if [ ${#parts[@]} -eq 0 ]; then
  echo "build: no CSS files found in $src" >&2
  exit 1
fi

{
  echo "/* Petrichor — GENERATED FILE. DO NOT EDIT."
  echo "   Edit the matching file in src/ and run ./src/build.sh */"
  echo
  for part in "${parts[@]}"; do
    echo "/* ══ $(basename "$part") ══════════════════════════════════ */"
    cat "$part"
    echo
  done
} > "$out"

echo "build: wrote $out from ${#parts[@]} file(s)"
