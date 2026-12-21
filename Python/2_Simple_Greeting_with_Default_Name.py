#!/usr/bin/env python3
import sys

print ("Simple Greeting with Default Name")

name = sys.argv[1] if len(sys.argv) > 1 else "learner"
print(f"Welcome to Python, {name}!")