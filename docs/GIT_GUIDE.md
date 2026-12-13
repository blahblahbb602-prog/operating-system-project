# Git & GitHub Guide — Sections 5.2 to 5.5

Run these commands **inside the `Operating_Systems_Project` folder on Ubuntu**,
in order. Take a screenshot at each `📸` marker (see `EVIDENCE_CHECKLIST.md`).

## 5.2 Configure Git and create a local repository

```bash
git config --global user.name "[REPLACE: Your Name]"
git config --global user.email "[REPLACE: you@example.com]"
git config --global --list          # verify

git init -b main
git status                          # 📸 working directory: files not yet tracked
```

**Concepts to explain in the report / viva:**
- **Working directory** — the real files you edit.
- **Staging area (index)** — files selected with `git add`, ready to commit.
- **Commit history** — permanent snapshots; `git log` shows them.

```bash
git add README.md scripts programs REPORT.md docs .gitignore
git status                          # 📸 staged files
git commit -m "Initial commit: scripts, programs, report draft"
git log --oneline                   # 📸 first commit in history
```

## 5.3 Track and review changes

```bash
echo "This line was added during the project." >> README.md
git status                          # 📸 README.md modified, not staged
git diff                            # 📸 shows exactly which lines changed
git add README.md
git commit -m "Document how to run the scripts"
git log --oneline                   # history records the development process
```

## 5.5 Branching (do this before GitHub, so the history is in the bounds)

```bash
git checkout -b feature-demo       # create + switch to a branch
echo "Branch feature demo." >> README.md
git add README.md && git commit -m "Add branch demo note"
git checkout main
git merge feature-demo             # fast-forward merge - no conflict 📸
git log --oneline --graph --all    # 📸 branch merged into main
```

### Creating and resolving a merge conflict

A conflict happens when **two branches change the same line** differently, so
Git cannot decide automatically. We create one deliberately:

```bash
printf 'Original line\n' > conflict_demo.txt
git add conflict_demo.txt && git commit -m "Add conflict demo file"

git checkout -b conflict-branch
printf 'Version from conflict-branch\n' > conflict_demo.txt
git commit -am "Change line on conflict-branch"

git checkout main
printf 'Version from main\n' > conflict_demo.txt
git commit -am "Change same line on main"

git merge conflict-branch          # 📸 CONFLICT - Git stops and warns
cat conflict_demo.txt              # 📸 shows <<<<<<< ======= >>>>>>> markers
```

Resolve it by editing the file to the agreed final content (keep both, or pick one):

```bash
printf 'Original line\nResolved: combines main and conflict-branch versions.\n' > conflict_demo.txt
git add conflict_demo.txt
git status                         # 📸 conflict resolved, merge in progress
git commit -m "Merge conflict-branch and resolve conflict in conflict_demo.txt"
git log --oneline --graph --all    # 📸 merge commit visible
cat conflict_demo.txt              # 📸 final resolved content, no markers left
```

**Explanation for the report:** the conflict was caused because both branches
edited the *same first line* of `conflict_demo.txt` after diverging from the
commit "Add conflict demo file". Git marked the two versions with
`<<<<<<<` / `=======` / `>>>>>>>`. We resolved it by choosing the final text
manually, staging it with `git add`, and completing the merge with a commit.

## 5.4 Connect to GitHub: push, pull, clone

1. On github.com: **New repository** → name it e.g. `operating-systems-project`
   → do **NOT** add a README/.gitignore (repo must start empty) → Create.
2. Copy its URL (SSH preferred). Authentication: SSH key or the system
   credential manager — **never** paste a token/password into any file.

```bash
git remote add origin git@github.com:[REPLACE:USERNAME]/operating-systems-project.git
# (HTTPS alternative: https://github.com/[REPLACE:USERNAME]/operating-systems-project.git)
git remote -v
git push -u origin main            # 📸 local commits now on GitHub
git push origin feature-demo       # optional: push the demo branch too
```

**Local vs remote:** the *local* repository is the `.git` folder on this Ubuntu
machine (your offline history). The *remote* is the copy on GitHub that your
teammate can clone/pull from. `push` sends local commits → remote;
`pull` fetches + merges remote changes → local.

```bash
cd ..                              # leave the repo, to prove clone works
git clone git@github.com:[REPLACE:USERNAME]/operating-systems-project.git
cd operating-systems-project       # 📸 cloned copy with full history
git log --oneline                  # same history as before
# keep the clone only for the screenshot, then remove it if you like:
cd .. && rm -rf operating-systems-project
cd Operating_Systems_Project       # (your real folder name)
git pull                           # 📸 'Already up to date' is a valid pull demo
```

> If `git push` asks for a password with HTTPS, cancel and use SSH:
> `ssh-keygen -t ed25519`, add the printed `~/.ssh/id_ed25519.pub` key under
> GitHub → Settings → SSH and GPG keys, then retry with the SSH remote above.
