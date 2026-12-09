#!/usr/bin/env bash
set -euo pipefail

out="${1:?Usage: check-output.sh OUTPUT_DIRECTORY}"
for f in index.html index.xml news/index.xml; do
  [ -s "$out/$f" ] || { echo "FAIL  missing $f in $out"; exit 1; }
done
if grep -ri --include='*.html' --include='*.xml' --include='*.svg' '<script' "$out"; then
  echo "FAIL  output contains a script"
  exit 1
else
  status=$?
  [ "$status" -eq 1 ] || exit "$status"
fi
[ ! -e "$out/tags" ] && [ ! -e "$out/categories" ] || { echo "FAIL  output contains taxonomy pages"; exit 1; }
echo "PASS  $out"
