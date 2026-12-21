#!/bin/bash

echo "5_Reading_Your_First_Positional_Argument.sh"

echo

# Greet a name passed on the command line, or use "friend" if omitted.

name="${1:-friend}"
role="${2:-learner}"
city="${3:-India}"

echo "Hello, $name! Role: $role | Location: $city"

echo