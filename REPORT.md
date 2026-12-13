# Operating Systems – Project
## Linux System Administration, Automation, and Development Environment

| Item | Details |
|---|---|
| Course | Operating Systems |
| Team members | Ahmed Ehab — 224101673 <br> Mario Moheb Jaqub — 224101675 |
| Submission date | 13 December 2026 |
| Environment | Ubuntu Linux — VirtualBox VM, Ubuntu 26.04.1 LTS (resolute), verified with `lsb_release -a` |
| GitHub repository | https://github.com/blahblahbb602-prog/operating-system-project |

---

## 1. Project overview

This project develops practical command-line skills in Ubuntu Linux: Bash
scripts for file and system administration, running programs written in
Python, C, C++, Java and Bash from the terminal, and using Git/GitHub for
version control and collaboration. It has two subprojects (Section 4 and
Section 5 of the brief). All destructive operations were performed only in
safe test directories created by the scripts themselves.

## 2. Learning objectives addressed

Managing files/directories/permissions and user/group information; searching
and processing text with pipelines; writing Bash scripts with variables,
input, conditions, loops, functions, arguments and exit statuses; running
interpreted and compiled programs; and using Git/GitHub including branching,
merging and conflict resolution.

---

## 3. Subproject 1 — Linux command-line management and automation

### 3.1 Directory and file management — `scripts/01_directory_file_management.sh`

- Creates the main directory (`$1`, default `$HOME/OS_Project`, an **absolute
  path**) and three subdirectories (`documents`, `data`, `backup_test`) with
  `mkdir -p`, so re-running never fails because a folder already exists.
- Creates sample files only if missing (a helper function checks `[ -f ... ]`
  first, so user content is never overwritten), then demonstrates `cp`
  (copy), `mv` (move/rename), and listing with `find | sort` (fallback when
  `tree` is not installed).
- **Relative vs absolute paths:** the script prints both, then `cd`s into the
  main directory and uses `./documents` (relative) to show it resolves
  against the current directory, while `$HOME/...` (absolute) works from
  anywhere.
- Removes exactly one designated test file, and only after a `case` safety
  check confirms its path is inside the project's own main directory.

![Script 01 run on Ubuntu: absolute and relative paths, existing files kept, copy, rename, tree output, designated test file removed](screenshots/01_directory_management.png)

### 3.2 Searching and text processing — `scripts/02_search_text_processing.sh`

- `find DIR -name "*.txt"` — files by name/extension.
- `grep -r -n -i --include="*.txt" -- WORD DIR` — locates a word/pattern
  recursively, case-insensitively, with line numbers; a missing word is
  handled instead of failing the script.
- `head -n 3` (first lines), `tail -n 3` (last lines), `wc` (line/word/byte
  counts), and pipelines such as
  `find DIR -name "*.txt" -exec cat {} + | sort | uniq -c | sort -nr`
  (duplicate line counts, most frequent first) and
  `... | tr ' ' '\n' | sort | uniq -c ...` (word frequencies via a pipe).
- Matching files/lines are counted with `| wc -l`; all output is saved with
  `tee` to `search_report.txt`, and the script exits non-zero if the report
  is empty.

![Script 02 output on Ubuntu: head/tail/wc, sort | uniq -c counts, word-frequency pipeline, report saved to search_report.txt](screenshots/02_search_text_processing.png)

### 3.3 Permissions and user/group management — `scripts/03_permissions_user_group.sh`

Permissions are three sets (owner, group, others) × three rights:

| Right | On a file | On a directory | Value |
|---|---|---|---|
| `r` read | view contents | list entries | 4 |
| `w` write | edit contents | create/delete entries | 2 |
| `x` execute | run as a program | enter/traverse | 1 |

The script creates `test_permissions/` and demonstrates `chmod 644`
(text file), `chmod 755` (executable script), `chmod 750` and `chmod 700`,
verifying each with `ls -l` and `stat`, then runs the now-executable script.
User/group information is shown with `whoami`, `id`, `groups`, `who`,
`head /etc/passwd`, `head /etc/group` and `getent group sudo`. User
administration (`useradd`, `groupadd`, …) is **shown but not executed** unless
running as root, because creating accounts on a shared machine is neither
safe nor necessary — the exact `sudo` commands and their clean-up are printed.

![Script 03 on Ubuntu: chmod results in ls -l (644 text file, 755 executable script, 750 directory), then whoami/id/groups/who and /etc/passwd and /etc/group information](screenshots/03_permissions_user_group.png)

### 3.4 System information report — `scripts/04_system_info_report.sh`

Builds a report (also saved to `system_report.txt`) from:

| Command | What it reports |
|---|---|
| `date` | current date/time |
| `whoami` | current username |
| `hostname` | machine name |
| `pwd` | present working directory |
| `uname -a` | kernel/OS information |
| `uptime` | uptime and load average |
| `df -h` | disk usage per filesystem, human-readable |
| `free -h` | RAM/swap usage |
| `ps aux` | snapshot of running processes |
| `id` | uid/gid/group memberships |

![Script 04 / cat system_report.txt on Ubuntu: ps aux process list and final id section of the saved system report](screenshots/04_system_info_report.png)

### 3.5 Automated backup — `scripts/05_backup_restore.sh`

- Backs up a chosen test directory with `tar -czf` into a **date-and-time
  stamped** file (`backup_YYYYMMDD_HHMMSS.tar.gz`), so separate runs never
  overwrite earlier backups. `-C` keeps paths inside the archive relative.
- Checks `$?` after `tar` and reports SUCCESS/FAILURE.
- Restores into a separate `restore_test_<stamp>/` folder (the original is
  never overwritten) and lists the archive with `tar -tzf`.
- Missing source directory: prints an error explaining how to create it and
  exits with status 1.

![Script 05 on Ubuntu: date-stamped tar backup created, archive contents listed, restore succeeded, and missing source directory correctly reported as an error](screenshots/05_backup_restore.png)

### 3.6 Advanced Bash script — `scripts/06_menu_driven.sh`

A menu-driven front-end to scripts 01–05 plus a guarded delete option.
It uses **functions** (`run_script`, `check_status`, one wrapper per task),
**variables**, **user input** (`read`), a **loop** (`while true`), **conditions**
(`case`/`if`), and **positional arguments** (`./06_menu_driven.sh sysinfo`,
`backup DIR`, `search WORD` run one task non-interactively). Every command's
exit status is checked and invalid menu choices produce a helpful message
instead of crashing.

**Preventing accidental deletion/overwriting:** `mkdir -p` is idempotent;
files are created only if missing; backups are uniquely date-stamped;
the delete option requires typing `y`, verifies the target is a regular
file, and removes only that single named file (`rm -f -- "$target"`, no
recursive/force deletion of directories).

![Script 06 menu on Ubuntu, waiting for a choice](screenshots/06_menu_driven.png)

![Script 06 after running the system-information task from the menu and then quitting with choice 0](screenshots/06_menu_after_task_and_quit.png)

---

## 4. Subproject 2 — Programming environment and version control

### 4.1 Interpreted vs compiled languages

| Language | Type | Tool used here | How it runs |
|---|---|---|---|
| Python | Interpreted | `python3` interpreter | reads source directly, no executable produced |
| Bash | Interpreted | `bash` | reads the script line by line |
| C | Compiled | `gcc` | source → native executable (`./c_program`) |
| C++ | Compiled | `g++` | source → native executable (`./cpp_program`) |
| Java | Compiled to bytecode | `javac` + `java` (JVM) | `javac` makes `.class` bytecode; the JVM runs it |

Programs (`programs/hello.py`, `main.c`, `main.cpp`, `Main.java`,
`script.sh`) each print a greeting, a running total 1→15, and a success
line, so their outputs are directly comparable. `programs/run_all.sh`
builds and runs all five and reports OK/MISSING/FAILED per tool:

```bash
python3 hello.py
gcc main.c -o c_program && ./c_program
g++ main.cpp -o cpp_program && ./cpp_program
javac Main.java && java Main
bash script.sh
```

![bash run_all.sh on Ubuntu: C, C++, Java and Bash sections each ending with finished successfully and OK](screenshots/programs_run_all.png)

![Each program run individually on Ubuntu: python3 hello.py, gcc + ./c_program, g++ + ./cpp_program, javac + java Main, and bash script.sh](screenshots/programs_individual.png)

### 4.2–4.5 Git configuration, tracking changes, GitHub, branching

Exact terminal sequences are documented in `docs/GIT_GUIDE.md` and were
performed in order:

1. **Configure + init (5.2):** `git config user.name/user.email`,
   `git init -b main`, `git status`, `git add`, `git commit`,
   `git log --oneline`. Working directory = files edited; staging area =
   changes selected by `git add`; commit history = permanent snapshots.
2. **Track changes (5.3):** edited `README.md`, inspected with
   `git status` and `git diff`, staged and committed with a meaningful
   message; `git log` shows the development history.
3. **Branch + merge (5.5):** `git checkout -b feature-demo`, committed a
   change, `git checkout main`, `git merge feature-demo`
   (fast-forward, no conflict).
4. **Merge conflict (5.5):** `conflict_demo.txt` was changed on the same
   first line in two branches after diverging. `git merge conflict-branch`
   stopped with a conflict; the file contained `<<<<<<<` / `=======` /
   `>>>>>>>` markers showing both versions. Resolution: edited the file to
   the agreed final text, `git add conflict_demo.txt`, and completed the
   merge with `git commit`. The cause was simultaneous edits to the same
   line; Git cannot choose between them automatically, so a human must.
5. **GitHub (5.4):** created an empty GitHub repository, added it as remote
   `origin` (SSH key authentication — no password/token in any file),
   `git push -u origin main`, `git pull`, and proved `git clone` by cloning
   into a separate folder and checking `git log`. The **local** repository
   is the `.git` copy on the Ubuntu machine; the **remote** is the GitHub
   copy teammates clone/pull from.

![Git configuration (updated to the team identity) and the amended initial commit](screenshots/git_config_and_initial_commit.png)

![git status and git diff showing the README change, then staging and committing it](screenshots/git_status_diff_commit.png)

![Branch feature-demo created, committed, merged back into main (fast-forward), and shown in git log --graph](screenshots/git_branch_and_merge.png)

![Merge conflict in conflict_demo.txt with <<<<<<<, ======= and >>>>>>> markers showing both versions](screenshots/git_merge_conflict.png)

![After resolving: All conflicts fixed but you are still merging, with the resolution staged](screenshots/git_conflict_resolved_status.png)

![Merge completed: git log --graph shows the merge commit joining both branches](screenshots/git_merge_graph.png)

![GitHub over SSH: successful push of main, git pull (Already up to date), clone into a clean folder, and identical git log in the clone](screenshots/git_push_pull_clone.png)

---

## 5. Evidence index

| Evidence | File / where |
|---|---|
| Six Bash scripts (§4.1–4.6) | `scripts/01_...sh` … `06_...sh` |
| Python/C/C++/Java/Bash programs (§5.1) | `programs/` + `run_all.sh` output |
| Git status/diff/log, branch/merge/conflict (§5.2–5.5) | `docs/GIT_GUIDE.md` + screenshots above |
| GitHub repository | https://github.com/blahblahbb602-prog/operating-system-project |
| Checklist of every screenshot to collect | `docs/EVIDENCE_CHECKLIST.md` |

## 6. Conclusion

We built six Bash automation scripts and example programs in Python, C, C++,
Java and Bash, ran all of them on Ubuntu 26.04.1 LTS in a VirtualBox VM, and
tracked the whole development with Git from the initial commit through
branching, a deliberately created and resolved merge conflict, and pushing to
GitHub over SSH. Two real problems occurred while testing: the package
installation was interrupted when the internet dropped mid-download, which we
diagnosed with `dpkg --audit` and a ping test and then fixed by simply
re-running the install; and the first `git push` failed with "Repository not
found" because the GitHub repository name differed by one letter, which we
fixed by correcting the remote URL. The missing-directory backup case also
confirmed that the backup script reports errors safely instead of deleting
anything. One improvement would be to add automated self-tests for the
scripts and install VirtualBox Guest Additions, which would enable shared
folders and clipboard sharing between the host and the VM.

---

## AI-use declaration (mandatory)

| Declaration item | Team response |
|---|---|
| Did you use any LLM or AI tool? (Yes/No) | Yes |
| If yes, list the tools used. | OpenCode (Muse Ember 1.1 Free) as a coding assistant |
| Did an AI tool generate any code or project content? (Yes/No) | Yes — initial drafts of the Bash scripts, example programs, guides and report structure |
| Did the team review, understand, test, and modify AI-generated material? (Yes/No) | Yes — every script and program was run and verified on Ubuntu in VirtualBox, all Git/GitHub steps (including SSH key generation, repository creation and key registration) were performed by the team on their own accounts, and errors encountered during testing (interrupted install, remote-name mismatch, quoting problems) were diagnosed and corrected by the team |

### Detailed record of AI assistance

| No. | LLM / AI tool | How was it used? | Relevant chat history |
|---|---|---|---|
| 1 | OpenCode (Muse Ember 1.1 Free) | Scaffolding the six Bash scripts and the Python/C/C++/Java/Bash example programs; explaining chmod, text-processing, backup and Git concepts; reviewing command syntax and terminal errors; drafting the report structure, Git guide and evidence checklist; typing commands into the Ubuntu VM terminal from the host at the team's request | Conversation transcript available from the team on request |

### Student declaration

We confirm that the information above is accurate, that all AI assistance has
been disclosed, and that we understand and take responsibility for the submitted work.

| Student name | Student ID | Signature | Date |
|---|---|---|---|
| Ahmed Ehab | 224101673 | | 13 December 2026 |
| Mario Moheb Jaqub | 224101675 | | 13 December 2026 |
