#!/usr/bin/env bash
# 06_menu_driven.sh  (Section 4.6 - Advanced / menu-driven Bash script)
# Combines tasks from scripts 01-05 behind a menu.
# Uses: variables, functions, user input (read), a loop, conditions (case/if),
#       positional arguments, and exit-status ($?) checking.
#
# Usage:
#   ./06_menu_driven.sh                 -> interactive menu
#   ./06_menu_driven.sh sysinfo         -> run one task, then exit
#   ./06_menu_driven.sh backup [DIR]    -> back up DIR (default ./data_to_backup)
#   ./06_menu_driven.sh search [WORD]   -> search $HOME/OS_Project for WORD
#
# Safety: nothing is deleted without an explicit "y" answer, deletion is
# restricted to files inside the folder named by the user, mkdir -p is used
# (safe if the folder exists), and backups are date-stamped (no overwriting).

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"   # folder containing this script

check_status() {  # $1 = status, $2 = message; exits non-zero on failure
    if [ "$1" -ne 0 ]; then
        echo "ERROR: $2 (exit status $1)" >&2
        return 1
    fi
}

run_script() {  # run a sibling script if it exists, else report the problem
    local name="$1"; shift
    if [ -f "$SCRIPT_DIR/$name" ]; then
        echo ">> bash $SCRIPT_DIR/$name $*"
        bash "$SCRIPT_DIR/$name" "$@"
        check_status $? "script $name failed"
    else
        echo "ERROR: missing script: $SCRIPT_DIR/$name" >&2
        return 1
    fi
}

task_sysinfo()  { run_script "04_system_info_report.sh"; }
task_backup()   { run_script "05_backup_restore.sh" "${1:-./data_to_backup}"; }
task_search()   { run_script "02_search_text_processing.sh" "" "${1:-Linux}"; }
task_folders()  { run_script "01_directory_file_management.sh"; }
task_perms()    { run_script "03_permissions_user_group.sh"; }

task_delete_test_file() {
    echo "Enter the path of a TEST file to delete (relative to $PWD):"
    read -r target
    if [ -z "$target" ]; then
        echo "Cancelled: empty path."; return 0
    fi
    if [ ! -f "$target" ]; then
        echo "ERROR: not a regular file: $target" >&2; return 1
    fi
    echo "You are about to delete ONLY this file: $target"
    printf "Type 'y' to confirm: "
    read -r ans
    case "$ans" in
        y|Y) rm -f -- "$target" && echo "Deleted: $target" ;;
        *)   echo "Cancelled - nothing was deleted." ;;
    esac
}

show_menu() {
    cat <<'EOF'

===== OS Project Menu =====
1) Create folders & sample files   (script 01)
2) Search & text processing        (script 02)
3) Permissions & user/group info   (script 03)
4) System information report       (script 04)
5) Backup a directory              (script 05)
6) Delete a test file (with confirmation)
0) Quit
===========================
EOF
}

# ---- Non-interactive mode via positional argument ----
case "${1:-}" in
    sysinfo) task_sysinfo;  exit $? ;;
    folders) task_folders;  exit $? ;;
    perms)   task_perms;    exit $? ;;
    backup)  task_backup "${2:-}"; exit $? ;;
    search)  task_search "${2:-}"; exit $? ;;
    "")      : ;;                       # no argument -> interactive menu below
    *) echo "Unknown argument: $1  (try: sysinfo|folders|perms|backup|search)" >&2; exit 1 ;;
esac

# ---- Interactive menu loop ----
while true; do
    show_menu
    printf "Enter your choice: "
    read -r choice
    case "$choice" in
        1) task_folders ;;
        2) printf "Word to search for [Linux]: "; read -r w; task_search "${w:-Linux}" ;;
        3) task_perms ;;
        4) task_sysinfo ;;
        5) printf "Directory to back up [./data_to_backup]: "; read -r d; task_backup "${d:-./data_to_backup}" ;;
        6) task_delete_test_file ;;
        0|q|Q) echo "Goodbye."; exit 0 ;;
        "") echo "Please enter a number (or 0 to quit)." ;;
        *)  echo "Invalid choice: '$choice' - please pick 0-6." >&2 ;;
    esac
    echo "Last command exit status: $?"
    printf "Press Enter to continue..."
    read -r _pause
done
