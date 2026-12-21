#!/bin/bash

echo "4_Printing_the_Current_Date_and_Time.sh"

echo

timestamp=$(TZ="Asia/Kolkata" date)

echo "Script ran at: $timestamp"