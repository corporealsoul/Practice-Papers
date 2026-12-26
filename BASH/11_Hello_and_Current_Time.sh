#!/usr/bin/env bash

echo "Hello & Current Time"

greeting="Hello"

greeting_argument=${1:-User}

current_time=$(date)
echo "$greeting $greeting_argument! your Current Time is $current_time."