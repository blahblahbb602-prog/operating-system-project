#!/usr/bin/env bash
# 02_search_text_processing.sh  (Section 4.2)
# find, grep, head, tail, sort, uniq, wc with pipes; saves a report file.
# Usage: ./02_search_text_processing.sh [DIR] [WORD]
#   Defaults: DIR = $HOME/OS_Project (falls back to ./demo_data), WORD = Linux
set -u

SEARCH_DIR="${1:-$HOME/OS_Project}"
WORD="${2:-Linux}"
REPORT="./search_report.txt"

if [ ! -d "$SEARCH_DIR" ]; then
    echo "Search dir not found, creating ./demo_data instead: $SEARCH_DIR" >&2
    SEARCH_DIR="./demo_data"
    mkdir -p "$SEARCH_DIR"
    printf 'Linux\nUbuntu\nBash\nLinux\nDebian\nBash\nLinux\n' > "$SEARCH_DIR/sample.txt"
    printf 'The Linux kernel\nLinux commands\nWorking with files\n' > "$SEARCH_DIR/notes.txt"
fi

echo "Searching in: $SEARCH_DIR   for word: $WORD"
{
    echo "=== find: .txt files ==="
    find "$SEARCH_DIR" -type f -name "*.txt" | sort

    echo
    echo "=== grep: lines containing '$WORD' (case-insensitive, with line numbers) ==="
    grep -r -n -i --include="*.txt" -- "$WORD" "$SEARCH_DIR" || echo "(no matches)"

    echo
    echo "=== Count of matching lines ==="
    grep -r -i --include="*.txt" -- "$WORD" "$SEARCH_DIR" | wc -l

    echo
    echo "=== Count of matching .txt files (find | wc -l) ==="
    find "$SEARCH_DIR" -type f -name "*.txt" | wc -l

    echo
    echo "=== head / tail of the first .txt file found ==="
    FIRST="$(find "$SEARCH_DIR" -type f -name "*.txt" | sort | head -n 1)"
    if [ -n "$FIRST" ]; then
        echo "-- head -n 3 $FIRST";  head -n 3 "$FIRST"
        echo "-- tail -n 3 $FIRST";  tail -n 3 "$FIRST"
        echo "-- wc $FIRST";         wc "$FIRST"
    fi

    echo
    echo "=== sort | uniq -c  (sorted duplicate counts over all .txt content) ==="
    find "$SEARCH_DIR" -type f -name "*.txt" -exec cat {} + 2>/dev/null | sort | uniq -c | sort -nr

    echo
    echo "=== Pipeline example: word frequency, most frequent first ==="
    find "$SEARCH_DIR" -type f -name "*.txt" -exec cat {} + 2>/dev/null | tr ' ' '\n' | sort | uniq -c | sort -nr | head -n 10
} | tee "$REPORT"

echo
echo "Report also saved to: $REPORT"
[ -s "$REPORT" ] && exit 0 || { echo "ERROR: report is empty" >&2; exit 1; }
