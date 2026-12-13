#!/usr/bin/env bash
# script.sh - Bash example program (Section 5.1, interpreted by bash).
# Run it either way:
#   bash script.sh [name]        (no executable permission needed)
#   chmod +x script.sh && ./script.sh [name]
# Bash is INTERPRETED: bash reads the script line by line and runs it.

NAME="${1:-student}"          # positional argument, with a default
greet() {                     # a function
    echo "Hello from Bash, $1!"
}
greet "$NAME"

total=0
for i in 1 2 3 4 5; do        # a loop
    total=$((total + i))
    echo "  count so far: $total"
done
echo "Bash program finished successfully."
exit 0
