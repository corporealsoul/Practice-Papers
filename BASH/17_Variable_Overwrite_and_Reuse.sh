#!/usr/bin/env bash

echo "Variable Overwrite & Reuse?"
echo

base_directory=${1:-.}

label="Workspace"
echo "$base_directory is the $label"
echo

label="Contents"
echo "$label of $base_directory are"
echo

ls -ltr $base_directory