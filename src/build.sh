#!/usr/bin/env bash
# Concatenates src/*.css into theme.css, in filename order.
#
# The numeric prefixes ARE the cascade order — 00 before 01 before 02.
# theme.css is a build artifact; edits to it are erased by the next run.
#
# Optionally deploys theme.css + manifest.json into a test vault. Set the
# vault root via the PETRICHOR_VAULT env var, or put the path on the first
# line of a .vault-path file at the repo root (gitignored — it is a local
# machine detail, not project configuration).
#
# The deploy exists because a symlink only works when the vault and the repo
# live on the same filesystem. Under WSL with a Windows-side vault it cannot:
# WSL writes an LX_SYMLINK reparse point pointing at a Linux path, which
# Windows Obsidian cannot resolve. Copying two files sidesteps all of it.

set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
src="$root/src"
out="$root/theme.css"
manifest="$root/manifest.json"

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

# ── optional deploy ──────────────────────────────────────────────
vault="${PETRICHOR_VAULT:-}"

if [ -z "$vault" ] && [ -f "$root/.vault-path" ]; then
  while IFS= read -r line || [ -n "$line" ]; do
    line="${line%%#*}"                 # strip comments
    line="${line#"${line%%[![:space:]]*}"}"  # trim leading space
    line="${line%"${line##*[![:space:]]}"}"  # trim trailing space
    [ -n "$line" ] && { vault="$line"; break; }
  done < "$root/.vault-path"
fi

[ -z "$vault" ] && exit 0

if [ ! -d "$vault" ]; then
  echo "build: vault not found at $vault — skipping deploy" >&2
  exit 1
fi

dest="$vault/.obsidian/themes/Petrichor"
mkdir -p "$dest"
cp "$out" "$manifest" "$dest/"
echo "build: deployed theme.css + manifest.json to $dest"
