#!/usr/bin/env python3
"""hello.py - Python example (Section 5.1, interpreted language).
Run with:  python3 hello.py [name]
Python is INTERPRETED: the python3 interpreter reads and runs this
source directly - there is no separate compiled executable.
"""
import sys

name = sys.argv[1] if len(sys.argv) > 1 else "student"
print(f"Hello from Python, {name}!")
total = 0
for i in range(1, 6):
    total += i
    print(f"  count so far: {total}")
print("Python program finished successfully.")
