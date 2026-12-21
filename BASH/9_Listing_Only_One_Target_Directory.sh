#!/usr/bin/env bash

echo "Listing Only One Target Directory"

target_dir="${1:-/mnt/d/PracticePapers/BASH}"

echo "Contents of $target_dir:"
ls -ltr "$target_dir"