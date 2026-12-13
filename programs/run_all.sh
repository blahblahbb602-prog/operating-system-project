#!/usr/bin/env bash
# run_all.sh - builds and runs every Section 5.1 example from the terminal.
# Run from this folder on Ubuntu:   bash run_all.sh
# It checks each tool exists first and reports OK / MISSING / FAILED.
cd "$(dirname "$0")" || exit 1

have() { command -v "$1" >/dev/null 2>&1; }
step() { echo; echo "===== $1 ====="; }

step "Python (interpreted: python3 interpreter)"
have python3 && python3 hello.py && echo "OK: python3" || echo "MISSING/FAILED: python3 (try: sudo apt install python3)"

step "C (compiled: gcc -> ./c_program)"
if have gcc; then
    gcc main.c -o c_program && ./c_program && echo "OK: gcc" || echo "FAILED: gcc build/run"
else echo "MISSING: gcc (try: sudo apt install gcc)"; fi

step "C++ (compiled: g++ -> ./cpp_program)"
if have g++; then
    g++ main.cpp -o cpp_program && ./cpp_program && echo "OK: g++" || echo "FAILED: g++ build/run"
else echo "MISSING: g++ (try: sudo apt install g++)"; fi

step "Java (javac -> Main.class bytecode, then java/JVM runs it)"
if have javac && have java; then
    javac Main.java && java Main && echo "OK: javac/java" || echo "FAILED: java build/run"
else echo "MISSING: javac/java (try: sudo apt install default-jdk)"; fi

step "Bash (interpreted: bash reads script.sh directly)"
bash script.sh && echo "OK: bash" || echo "FAILED: bash"

echo
echo "All available programs above should end with 'finished successfully'."
