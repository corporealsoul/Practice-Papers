#!/usr/bin/env bash

echo "Printing Multiple Positional Arguments Safely"

argument_1="${1:-argument_one}"
argument_2="${2:-argument_two}"

echo "first Argument : $argument_1, Second Argument : $argument_2"