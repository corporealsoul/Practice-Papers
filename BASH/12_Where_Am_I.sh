#!/usr/bin/env bash

echo "Where Am I?"
echo

greeting="Hello"

greeting_argument=${1:-$(whoami)}

location=$(pwd)

echo "$greeting $greeting_argument! your working directory is : $location"