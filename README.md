# Operating Systems Project — Linux System Administration, Automation, and Development Environment

> **Before submitting:** replace every `[REPLACE: ...]` in `REPORT.md` with your
> team members' real names/IDs, run everything on Ubuntu, take your own
> screenshots there, and complete the AI-use declaration honestly (see REPORT.md).
> Do not submit outputs you have not actually run and understood.

## Layout

```
Operating_Systems_Project/
├── README.md                  <- this file
├── REPORT.md                  <- final report (fill in the [REPLACE:] parts)
├── .gitignore
├── scripts/                   <- Subproject 1 (six Bash scripts, Section 4)
│   ├── 01_directory_file_management.sh    4.1 dirs/files, absolute+relative paths
│   ├── 02_search_text_processing.sh       4.2 find/grep/head/tail/sort/uniq/wc
│   ├── 03_permissions_user_group.sh       4.3 chmod, whoami/id/groups
│   ├── 04_system_info_report.sh           4.4 whoami/date/hostname/df/free/ps
│   ├── 05_backup_restore.sh               4.5 date-stamped tar backup + restore
│   └── 06_menu_driven.sh                  4.6 menu, functions, input, exit status
├── programs/                  <- Subproject 2 (Section 5.1)
│   ├── hello.py               Python  (interpreted)
│   ├── main.c                 C       (compiled with gcc)
│   ├── main.cpp               C++     (compiled with g++)
│   ├── Main.java              Java    (javac -> bytecode -> JVM)
│   ├── script.sh              Bash    (interpreted by bash)
│   └── run_all.sh             builds & runs all of the above
└── docs/
    ├── GIT_GUIDE.md           Sections 5.2-5.5: init/status/add/commit/log/diff,
    │                          GitHub push/pull/clone, branch/merge/conflict
    └── EVIDENCE_CHECKLIST.md  screenshots/evidence to collect on Ubuntu
```

## Setup on Ubuntu (once)

```bash
sudo apt update
sudo apt install -y python3 gcc g++ default-jdk git tree
```

## Run everything (from the project folder)

```bash
chmod +x scripts/*.sh programs/*.sh

# Subproject 1
bash scripts/01_directory_file_management.sh
bash scripts/02_search_text_processing.sh
bash scripts/03_permissions_user_group.sh
bash scripts/04_system_info_report.sh
mkdir -p data_to_backup && echo "important file" > data_to_backup/file1.txt
bash scripts/05_backup_restore.sh ./data_to_backup
bash scripts/06_menu_driven.sh          # interactive menu
bash scripts/06_menu_driven.sh sysinfo  # same script, non-interactive argument

# Subproject 2 - programs
cd programs && bash run_all.sh && cd ..
# ...or individually:
#   python3 programs/hello.py
#   gcc programs/main.c -o programs/c_program && ./programs/c_program
#   g++ programs/main.cpp -o programs/cpp_program && ./programs/cpp_program
#   javac programs/Main.java && java -cp programs Main
#   bash programs/script.sh
```

## Git / GitHub

Follow `docs/GIT_GUIDE.md` step by step — it contains the exact commands for
configuring Git, committing, branching, merging, creating **and resolving** a
merge conflict, and pushing/cloning to GitHub. **Never** put a password/token
in any file in this repo; use SSH keys or GitHub's credential manager.

## What this starter does NOT do for you

- It cannot create your GitHub repository (you need your own account/login).
- Screenshots must be taken on your Ubuntu machine by you (see checklist).
- Names, IDs, signatures and the AI declaration must be completed by your team.
This line was added during the project.
Branch feature demo.
