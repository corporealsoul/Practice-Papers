#!/usr/bin/env python3

print ("Disk / File Size in Kilobytes")

byte_count = int(input("Enter byte count : "))
kb_count = byte_count / 1024

print (f"{byte_count} bytes = {kb_count} KB")