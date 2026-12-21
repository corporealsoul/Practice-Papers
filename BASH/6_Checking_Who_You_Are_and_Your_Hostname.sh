#!/usr/bin/env bash

# echo "Checking Who You Are and Your Hostname"

user_name=$(whoami)
host_name=$(hostname)

echo "Signed in as $user_name on $host_name"