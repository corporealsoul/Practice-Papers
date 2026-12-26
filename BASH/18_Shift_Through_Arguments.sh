#!/usr/bin/env bash

echo "Shift Through Arguments?"
echo

first="${1:-none}"
shift 2>/dev/null || true
second="${1:-none}"

echo "First arg: $first"
echo "Next arg after shift: $second"