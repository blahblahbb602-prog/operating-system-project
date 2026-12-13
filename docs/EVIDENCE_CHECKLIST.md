# Evidence Checklist — screenshots to take YOURSELF on Ubuntu

Do **not** use AI-generated or fabricated screenshots. Run each item, then
screenshot the real terminal. Tick them off before submitting.

## Subproject 1 (Section 4)
- [ ] `bash scripts/01_directory_file_management.sh` + `find $HOME/OS_Project | sort` (or `tree`)
- [ ] `bash scripts/02_search_text_processing.sh` + `cat search_report.txt`
- [ ] `bash scripts/03_permissions_user_group.sh` + `ls -l test_permissions`
- [ ] `bash scripts/04_system_info_report.sh` + `cat system_report.txt`
- [ ] `bash scripts/05_backup_restore.sh ./data_to_backup` + `ls -lh backups/ restore_test_*/`
      + missing-dir case: `bash scripts/05_backup_restore.sh ./does_not_exist` (shows error, exit 1)
- [ ] `bash scripts/06_menu_driven.sh` — menu, one task, one invalid choice, quit

## Subproject 2 — programs (Section 5.1)
- [ ] `cd programs && bash run_all.sh` (all five "finished successfully")
- [ ] individual commands visible: `python3 hello.py`, `gcc main.c -o c_program && ./c_program`,
      `g++ main.cpp -o cpp_program && ./cpp_program`, `javac Main.java && java Main`, `bash script.sh`

## Git (Sections 5.2–5.5)
- [ ] `git config --global --list`
- [ ] `git status` before/after `git add`
- [ ] `git diff` showing a real change
- [ ] `git log --oneline` / `git log --oneline --graph --all`
- [ ] branch creation + merge: `git checkout -b feature-demo` … `git merge feature-demo`
- [ ] merge conflict: `cat conflict_demo.txt` **with** `<<<<<<<` markers, then resolved file after
- [ ] `git status` showing "all conflicts fixed but you are still merging"
- [ ] GitHub: `git remote -v`, successful `git push`, browser screenshot of the repo page
- [ ] `git clone ...` into a test folder + `git log --oneline` inside the clone
- [ ] `git pull` output

## Report/admin
- [ ] `REPORT.md` names/IDs filled, AI declaration completed honestly, signatures added
- [ ] GitHub repo link pasted into REPORT.md and working (check in a private/incognito window)
