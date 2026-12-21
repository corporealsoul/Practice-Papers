#!/usr/bin/env bash

echo "Appending a Line to a Scratch Log File"

log_file="./bash_practice.log"
note=${1:-completed Day 2 check}

echo "$(TZ="Asia/Kolkata" date) - $note" >> "$log_file"
echo "Appended note to $log_file"