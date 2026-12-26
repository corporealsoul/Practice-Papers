#!/usr/bin/env bash

echo "Practice File Stamp?"
echo

outfile=${1:-./bash_practice.log}
timestamp=$(date)

{ echo ""; echo "Practiced at $timestamp"; } >> "$outfile"
echo "Wrote to $outfile"