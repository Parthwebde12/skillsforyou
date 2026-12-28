<div align="center">

<a href="https://github.com/skillsforyou">
  <img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=600&size=28&duration=2600&pause=1600&color=6C63FF&center=true&vCenter=true&width=420&lines=skillsforyou" alt="skillsforyou" />
</a>

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg?style=flat-square)](LICENSE)
[![Skills](https://img.shields.io/badge/skills-5-6C63FF?style=flat-square)](#skills)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg?style=flat-square)](CONTRIBUTING.md)

</div>

A small collection of agent skills I use to make day to day work with AI coding tools smoother. Instead of stuffing a session with dozens of generic rules, each skill focuses on one specific habit, like checking the repo before editing, keeping diffs small, or asking before running git commands that affect history.

Everything here is plain Markdown (`SKILL.md`), so you can read, tweak, or drop any skill into your setup in a few seconds.

## Skills

| Skill | When it helps |
| --- | --- |
| [`context-budget`](skills/context-budget/SKILL.md) | Long sessions where noisy logs or unnecessary file reads start crowding the context window. Covers searching first, summarizing output, and leaving clean handoff notes. |
| [`diff-minimalist`](skills/diff-minimalist/SKILL.md) | Bug fixes and small feature edits where you want a clean diff that matches the repo's style without unrelated refactors or formatting churn. |
| [`assumption-audit`](skills/assumption-audit/SKILL.md) | Requests that leave out key details or have multiple valid approaches. Surfaces the few assumptions that actually matter before any code gets written. |
| [`repo-recon`](skills/repo-recon/SKILL.md) | Starting work in an unfamiliar codebase or module. Guides a quick first pass over layout, commands, entry points, and local conventions. |
| [`git-approval-gate`](skills/git-approval-gate/SKILL.md) | Keeping control over git and GitHub actions. Requires a quick preview and an explicit yes before staging, committing, pushing, or touching PRs and issues. |

## Install

Copy any skill folder into your coding agent's skills directory:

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
