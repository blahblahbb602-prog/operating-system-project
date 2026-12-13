#!/usr/bin/env bash
# 01_directory_file_management.sh  (Section 4.1)
# Creates a main project directory + 3 subdirectories, sample files,
# copies / moves / renames files, shows the tree, and removes ONE
# designated test file. Safe to re-run: existing items are kept.
# Usage: ./01_directory_file_management.sh [MAIN_DIR]
#   MAIN_DIR defaults to $HOME/OS_Project  (an absolute path)

# --- Variables & positional argument ($1) ---
MAIN_DIR="${1:-$HOME/OS_Project}"
# Convert to an absolute path so relative/absolute demos below are clear:
case "$MAIN_DIR" in
    /*) ABS_MAIN="$MAIN_DIR" ;;
    *)  ABS_MAIN="$PWD/$MAIN_DIR" ;;
esac
SUBDIRS=("documents" "data" "backup_test")

echo "Main directory (argument): $MAIN_DIR"
echo "Absolute path            : $ABS_MAIN"
echo "Current directory (pwd)  : $PWD"

# --- Create directories (mkdir -p never fails if it already exists) ---
for d in "${SUBDIRS[@]}"; do
    if [ -d "$ABS_MAIN/$d" ]; then
        echo "Already exists, keeping it: $ABS_MAIN/$d"
    else
        mkdir -p "$ABS_MAIN/$d"
        if [ $? -ne 0 ]; then
            echo "ERROR: could not create $ABS_MAIN/$d" >&2
            exit 1
        fi
        echo "Created: $ABS_MAIN/$d"
    fi
done

# --- Create sample files (only if missing, so re-runs don't overwrite) ---
create_if_missing() {  # function: $1 = path, $2 = content
    if [ -f "$1" ]; then
        echo "File already exists, not overwriting: $1"
    else
        printf '%s\n' "$2" > "$1" || { echo "ERROR writing $1" >&2; exit 1; }
        echo "Created file: $1"
    fi
}
create_if_missing "$ABS_MAIN/documents/notes.txt" "Linux is an operating system kernel.
Bash is a command-line shell.
This notes file is used by the search script."
create_if_missing "$ABS_MAIN/data/numbers.txt" "10
Linux
20
Linux
30
Ubuntu"
create_if_missing "$ABS_MAIN/documents/to_copy.txt" "This file will be copied and then renamed."

# --- Demonstrate a RELATIVE path ---
echo
echo "== Relative path demo: cd into the main dir, then use ./documents =="
( cd "$MAIN_DIR" && ls -l ./documents )

# --- Copy a file ---
echo
if [ -f "$ABS_MAIN/documents/to_copy.txt" ]; then
    cp "$ABS_MAIN/documents/to_copy.txt" "$ABS_MAIN/data/to_copy_copy.txt" \
        && echo "Copied -> $ABS_MAIN/data/to_copy_copy.txt" \
        || { echo "ERROR: cp failed" >&2; exit 1; }
fi

# --- Move / rename a file (mv = move when dir changes, rename when not) ---
if [ -f "$ABS_MAIN/data/to_copy_copy.txt" ]; then
    mv "$ABS_MAIN/data/to_copy_copy.txt" "$ABS_MAIN/data/renamed_file.txt" \
        && echo "Renamed -> $ABS_MAIN/data/renamed_file.txt"
fi

# --- Display the resulting structure ---
echo
echo "== Directory structure =="
if command -v tree >/dev/null 2>&1; then
    tree "$ABS_MAIN"
else
    find "$ABS_MAIN" | sort   # fallback if 'tree' is not installed
fi

# --- Remove ONE designated test file, with a safety check ---
TEST_FILE="$ABS_MAIN/data/delete_me.txt"
create_if_missing "$TEST_FILE" "Designated test file - safe to delete."
case "$TEST_FILE" in
    "$ABS_MAIN"/*)   # only ever delete inside our own main directory
        rm -f "$TEST_FILE" && echo "Removed designated test file: $TEST_FILE" ;;
    *) echo "Refusing to delete outside $ABS_MAIN: $TEST_FILE" >&2; exit 1 ;;
esac

echo "Done. Exit status: 0"
exit 0
