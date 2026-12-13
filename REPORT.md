# Operating Systems – Project
## Linux System Administration, Automation, and Development Environment

| Item | Details |
|---|---|
| Course | Operating Systems |
| Team members | [REPLACE: Student 1 name — Student ID] <br> [REPLACE: Student 2 name — Student ID] |
| Submission date | [REPLACE: date of submission] |
| Environment | Ubuntu Linux — [REPLACE: VM / physical machine, Ubuntu version from `lsb_release -a`] |
| GitHub repository | [REPLACE: paste working https://github.com/USERNAME/operating-systems-project link] |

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

> [REPLACE: insert your Ubuntu screenshot of running this script + tree output]

### 3.2 Searching and text processing — `scripts/02_search_text_processing.sh`

- `find DIR -name "*.txt"` — files by name/extension.
- `grep -r -n -i -- WORD DIR --include="*.txt"` — locates a word/pattern
  recursively, case-insensitively, with line numbers; a missing word is
  handled instead of failing the script.
- `head -n 3` (first lines), `tail -n 3` (last lines), `wc` (line/word/byte
  counts), and pipelines such as `cat DIR/*.txt | sort | uniq -c | sort -nr`
  (duplicate line counts, most frequent first) and
  `... | tr ' ' '\n' | sort | uniq -c ...` (word frequencies via a pipe).
- Matching files/lines are counted with `| wc -l`; all output is saved with
  `tee` to `search_report.txt`, and the script exits non-zero if the report
  is empty.

> [REPLACE: insert screenshot + `cat search_report.txt`]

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

> [REPLACE: insert screenshot showing `ls -l` before/after chmod]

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

> [REPLACE: insert screenshot / the real `system_report.txt` from your Ubuntu VM]

### 3.5 Automated backup — `scripts/05_backup_restore.sh`

- Backs up a chosen test directory with `tar -czf` into a **date-and-time
  stamped** file (`backup_YYYYMMDD_HHMMSS.tar.gz`), so separate runs never
  overwrite earlier backups. `-C` keeps paths inside the archive relative.
- Checks `$?` after `tar` and reports SUCCESS/FAILURE.
- Restores into a separate `restore_test_<stamp>/` folder (the original is
  never overwritten) and lists the archive with `tar -tzf`.
- Missing source directory: prints an error explaining how to create it and
  exits with status 1.

> [REPLACE: insert screenshot of backup + restore + the missing-directory error]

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

> [REPLACE: insert screenshots of the menu, an invalid choice, and quitting]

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
python3 hello.py "YourName"
gcc main.c -o c_program && ./c_program
g++ main.cpp -o cpp_program && ./cpp_program
javac Main.java && java Main "YourName"
bash script.sh
```

> [REPLACE: insert Ubuntu screenshot of `bash run_all.sh` output]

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

> [REPLACE: insert screenshots — git log graph, conflict markers, resolved
> file, GitHub repo page, clone folder. See docs/EVIDENCE_CHECKLIST.md]

---

## 5. Evidence index

| Evidence | File / where |
|---|---|
| Six Bash scripts (§4.1–4.6) | `scripts/01_...sh` … `06_...sh` |
| Python/C/C++/Java/Bash programs (§5.1) | `programs/` + `run_all.sh` output |
| Git status/diff/log, branch/merge/conflict (§5.2–5.5) | `docs/GIT_GUIDE.md` + screenshots above |
| GitHub repository | [REPLACE: link] |
| Checklist of every screenshot to collect | `docs/EVIDENCE_CHECKLIST.md` |

## 6. Conclusion

[REPLACE: 3–5 sentences in your own words — what you built, what broke while
testing (e.g. the merge conflict, a failed backup with a missing source), and
how you fixed it. Mention one thing you would improve.]

---

## AI-use declaration (mandatory)

| Declaration item | Team response |
|---|---|
| Did you use any LLM or AI tool? (Yes/No) | [REPLACE: Yes/No — answer truthfully] |
| If yes, list the tools used. | [REPLACE: e.g. "OpenCode (Muse) as a coding assistant"] |
| Did an AI tool generate any code or project content? (Yes/No) | [REPLACE: answer truthfully, e.g. "Yes — initial drafts of the scripts/report structure"] |
| Did the team review, understand, test, and modify AI-generated material? (Yes/No) | [REPLACE: must be Yes before submitting — actually run/test/edit everything first] |

### Detailed record of AI assistance

| No. | LLM / AI tool | How was it used? | Relevant chat history |
|---|---|---|---|
| 1 | [REPLACE: tool name] | [REPLACE: e.g. "scaffolding scripts, explaining chmod/git concepts, reviewing syntax"] | [REPLACE: paste transcript / link] |
| 2 | | | |

### Student declaration

We confirm that the information above is accurate, that all AI assistance has
been disclosed, and that we understand and take responsibility for the submitted work.

| Student name | Student ID | Signature | Date |
|---|---|---|---|
| [REPLACE] | [REPLACE] | | [REPLACE] |
| [REPLACE] | [REPLACE] | | [REPLACE] |
