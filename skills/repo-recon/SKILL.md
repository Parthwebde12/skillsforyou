---
name: repo-recon
description: Run a fast, focused first-pass survey of an unfamiliar repository before editing code. Use at the start of a task in a new codebase or when switching to an unfamiliar module.
---

# Repo Recon

Before changing a file in an unfamiliar repo, spend one turn learning how it actually works. Guessing conventions wastes more time than checking them.

## What to Check First

1. **Top-level layout:** List the root directory to spot the language, framework, package manager, and test setup.
2. **How to run & verify:** Read `README.md`, `package.json`, `pyproject.toml`, or `Makefile` for the exact dev, build, lint, and test commands.
3. **Entry points:** Find where requests, CLI commands, or background jobs start — don't crawl every file.
4. **Local conventions:** Skim one recent or neighboring file to match naming, error handling, and folder structure.
5. **Gotchas:** Check `.gitignore`, config files, and any project rule files (`AGENTS.md`, `CLAUDE.md`, etc.).

## Output Style

Keep your notes to 4–6 short bullet points:
- Stack & package manager
- Where the relevant code lives
- Test/build command
- Any surprises or constraints

Once you have those facts, stop exploring and start the task.
