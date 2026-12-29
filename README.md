<div align="center">

<a href="https://github.com/skillsforyou">
  <img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=600&size=28&duration=2600&pause=1600&color=6C63FF&center=true&vCenter=true&width=420&lines=skillsforyou" alt="skillsforyou" />
</a>

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg?style=flat-square)](LICENSE)
[![Skills](https://img.shields.io/badge/skills-6-6C63FF?style=flat-square)](#skills)
[![Validate Skills](https://github.com/Parthwebde12/skillsforyou/actions/workflows/validate.yml/badge.svg)](https://github.com/Parthwebde12/skillsforyou/actions/workflows/validate.yml)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg?style=flat-square)](CONTRIBUTING.md)

</div>

A small collection of agent skills I use to make day to day work with AI coding tools smoother. Instead of stuffing a session with dozens of generic rules, each skill focuses on one specific habit, like checking the repo before editing, keeping diffs small, or asking before running git commands that affect history.

Everything here is plain Markdown (`SKILL.md`), so you can read, tweak, or drop any skill into your setup in a few seconds.

## Works With

<p align="left">
  <a href="#install" title="Antigravity"><img src="https://cdn.simpleicons.org/google/6C63FF" alt="Antigravity" width="28" height="28" /></a>&nbsp;&nbsp;&nbsp;
  <a href="#install" title="Claude Code"><img src="https://cdn.simpleicons.org/anthropic/D97757" alt="Claude Code" width="28" height="28" /></a>&nbsp;&nbsp;&nbsp;
  <a href="#install" title="Codex CLI"><img src="https://api.iconify.design/simple-icons/openai.svg?color=%2310A37F" alt="Codex CLI" width="28" height="28" /></a>&nbsp;&nbsp;&nbsp;
  <a href="#install" title="Cursor"><img src="https://cdn.simpleicons.org/cursor/7C8698" alt="Cursor" width="28" height="28" /></a>&nbsp;&nbsp;&nbsp;
  <a href="#install" title="Gemini CLI"><img src="https://cdn.simpleicons.org/googlegemini/4285F4" alt="Gemini CLI" width="28" height="28" /></a>
</p>

## Skills

| Skill | When it helps |
| --- | --- |
| [`context-budget`](skills/context-budget/SKILL.md) | Long sessions where noisy logs or unnecessary file reads start crowding the context window. Covers searching first, summarizing output, and leaving clean handoff notes. |
| [`diff-minimalist`](skills/diff-minimalist/SKILL.md) | Bug fixes and small feature edits where you want a clean diff that matches the repo's style without unrelated refactors or formatting churn. |
| [`assumption-audit`](skills/assumption-audit/SKILL.md) | Requests that leave out key details or have multiple valid approaches. Surfaces the few assumptions that actually matter before any code gets written. |
| [`repo-recon`](skills/repo-recon/SKILL.md) | Starting work in an unfamiliar codebase or module. Guides a quick first pass over layout, commands, entry points, and local conventions. |
| [`git-approval-gate`](skills/git-approval-gate/SKILL.md) | Keeping control over git and GitHub actions. Requires a quick preview and an explicit yes before staging, committing, pushing, or touching PRs and issues. |
| [`error-triage`](skills/error-triage/SKILL.md) | Failing tests, builds, or commands where you want the agent to trace the first real root cause and verify one targeted fix at a time instead of guessing. |

## Install

### Quick Install

Install all skills into `~/.agents/skills` in one command:

```bash
# macOS / Linux / Git Bash
./scripts/install.sh
```

```powershell
# Windows (PowerShell)
.\scripts\install.ps1
```

Target a specific agent preset (`agents`, `claude`, `codex`, `cursor`, `gemini`, or `all`), symlink for easy `git pull` updates, or pick specific skills:

```bash
# Install for all supported agents using symlinks
./scripts/install.sh --agent all --symlink

# Install selected skills for Claude Code
./scripts/install.sh --agent claude repo-recon diff-minimalist

# Preview or list available skills
./scripts/install.sh --dry-run
./scripts/install.sh --list
```

```powershell
# Install for all supported agents using symlinks
.\scripts\install.ps1 -Agent all -Symlink

# Install selected skills for Claude Code
.\scripts\install.ps1 -Agent claude -Skills repo-recon,diff-minimalist

# Preview or list available skills
.\scripts\install.ps1 -DryRun
.\scripts\install.ps1 -List
```

Use `--target <dir>` (Bash) or `-TargetDir <dir>` (PowerShell) if you want a custom folder.

### Manual Install

Or copy any skill folder directly into your coding agent's skills directory:

```text
~/.agents/skills/<skill-name>/SKILL.md   # Antigravity / shared
~/.claude/skills/<skill-name>/SKILL.md   # Claude Code
~/.codex/skills/<skill-name>/SKILL.md    # Codex CLI
~/.cursor/skills/<skill-name>/SKILL.md   # Cursor
~/.gemini/skills/<skill-name>/SKILL.md   # Gemini CLI
```

Each skill stands on its own, so you can install all of them or just the ones you want.

## Contributing

If you have a practical skill that has saved you time with coding agents, feel free to open a PR. See [`CONTRIBUTING.md`](CONTRIBUTING.md) for how skills are structured, and use [`skills/_template`](skills/_template/SKILL.md) as a starting point.

## License

Released under the [MIT License](LICENSE).
