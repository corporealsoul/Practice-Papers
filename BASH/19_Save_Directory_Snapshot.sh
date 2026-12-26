#!/usr/bin/env bash

echo "Save Directory Snapshot?"
echo

target="${1:-.}"
day_tag=$(date)

report="./ls_${day_tag}.txt"

ls -la "$target" > "$report"
echo "Saved snapshot to $report"