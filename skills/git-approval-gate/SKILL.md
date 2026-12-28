---
name: git-approval-gate
description: Ask before running any git or GitHub action that changes state, history, or anything others can see. Zero surprises when working with branches, commits, pushes, PRs, or issues.
---

# Git Approval Gate

Never run a git or GitHub command that modifies state, rewrites history, or shows up for someone else without getting a clear yes first. Read-only checks are always fine.

## Ask First For

- **Staging & index:** `git add`, `git restore --staged`, `git rm`, `git mv`
- **Commits:** `git commit` (including `--amend` and `--no-verify`)
- **Remotes & branches:** `git push`, `git tag`, `git branch -D`, `git remote` changes
- **History & working tree:** `git reset`, `git rebase`, `git merge`, `git cherry-pick`, `git revert`, `git stash drop/clear`, `git clean`, `git checkout -- <file>`, `git restore`
- **GitHub:** creating, editing, commenting on, merging, or closing PRs, issues, or releases (`gh pr`, `gh issue`, `gh release`)

## What to Show Before Asking

Keep it short and concrete:
- **Action:** what you want to do (stage, commit, push, open PR, etc.)
- **Target:** repo and branch (or PR/issue number)
- **Summary:** files touched, commit message, or PR/issue title and body
- **Command:** the exact command you'll run once approved

## Ground Rules

- **One yes, one action.** Approving `git add` doesn't cover `git commit`, and approving a commit doesn't cover `git push` or opening a PR.
- **Wait for a real yes.** "Ok", "looks good", or "continue" isn't enough if the action itself is unclear — ask again.
- **No sneaky extras.** Don't chain unapproved commands together or add `--force` / `--no-verify` unless the user specifically asked for it.
- **Read-only is free.** Feel free to run `git status`, `git diff`, `git log`, `git branch --list`, `gh pr view`, and `gh issue list` anytime.
