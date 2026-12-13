#!/usr/bin/env bash
# 05_backup_restore.sh  (Section 4.5)
# Date-stamped tar backup of a test directory + restore demo.
# Each run gets a UNIQUE name (date + time) so old backups are never overwritten.
# Usage: ./05_backup_restore.sh [SOURCE_DIR] [BACKUP_DIR]
#   Defaults: SOURCE_DIR=./data_to_backup  BACKUP_DIR=./backups

SOURCE="${1:-./data_to_backup}"
BACKUP_DIR="${2:-./backups}"

# --- Handle the missing-source case explicitly ---
if [ ! -d "$SOURCE" ]; then
    echo "ERROR: source directory does not exist: $SOURCE" >&2
    echo "Create it first, e.g.:  mkdir -p $SOURCE && echo hello > $SOURCE/file1.txt" >&2
    exit 1
fi

mkdir -p "$BACKUP_DIR" || { echo "ERROR: cannot create $BACKUP_DIR" >&2; exit 1; }

STAMP="$(date +%Y%m%d_%H%M%S)"
BACKUP_FILE="$BACKUP_DIR/backup_${STAMP}.tar.gz"

echo "Backing up:  $SOURCE"
echo "Backup file: $BACKUP_FILE"

# tar: -c create, -z gzip compress, -f file.  -C changes dir so paths inside
# the archive stay relative (no 'leading /' warnings, easy restore).
PARENT="$(dirname "$SOURCE")"
BASE="$(basename "$SOURCE")"
tar -czf "$BACKUP_FILE" -C "$PARENT" "$BASE"
if [ $? -ne 0 ]; then
    echo "FAILURE: tar could not create the backup" >&2
    exit 1
fi
echo "SUCCESS: backup created ($(du -h "$BACKUP_FILE" | cut -f1))"

echo
echo "== Archive contents =="
tar -tzf "$BACKUP_FILE"

# --- Restore demo into a separate folder (never overwrites the original) ---
RESTORE_DIR="./restore_test_${STAMP}"
mkdir -p "$RESTORE_DIR"
tar -xzf "$BACKUP_FILE" -C "$RESTORE_DIR"
if [ $? -ne 0 ]; then
    echo "FAILURE: restore failed" >&2
    exit 1
fi
echo
echo "SUCCESS: restored to $RESTORE_DIR"
find "$RESTORE_DIR" -type f | sort
echo "List of backups kept so far:"
ls -lh "$BACKUP_DIR"
exit 0
