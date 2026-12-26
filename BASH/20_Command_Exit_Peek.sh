#!/usr/bin/env bash

echo "Command Exit Peek?"
echo

target="${1:-/tmp}"

ls -d "$target" >/dev/null 2>&1
status=$?

echo "Checked '$target' -> exit code: $status"
echo "Script name: $0"