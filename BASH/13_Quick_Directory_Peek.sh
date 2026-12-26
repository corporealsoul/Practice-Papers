#!/usr/bin/env bash

echo "Quick Directory Peek?"
echo

greeting="Hello"

greeting_argument=${1:-$(whoami)}

location=$(pwd)

target_dir=${2:-$location}

echo "$greeting $greeting_argument! your working directory is : $location, and the contents are"
echo
ls -ltr $target_dir