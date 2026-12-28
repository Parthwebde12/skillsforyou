# skillsforyou

A small collection of practical skills for getting better work out of AI coding agents.

Most agent packs dump dozens of generic rules into context. These focus on a few everyday habits that actually keep sessions fast, clean, and easy to review.

## Skills

| Skill | What it does |
| --- | --- |
| [`context-budget`](skills/context-budget/SKILL.md) | Keeps long sessions lean, cuts noisy output, and leaves clean handoffs. |
| [`diff-minimalist`](skills/diff-minimalist/SKILL.md) | Sticks to small, targeted edits with no drive-by refactors. |
| [`assumption-audit`](skills/assumption-audit/SKILL.md) | Calls out key assumptions and blocking questions before writing code. |
| [`repo-recon`](skills/repo-recon/SKILL.md) | Maps an unfamiliar repo's layout, commands, and conventions before editing. |

## Install

Copy any skill folder into your agent's skills directory:

- **Antigravity / shared:** `~/.agents/skills/<skill-name>/SKILL.md`
- **Claude Code:** `~/.claude/skills/<skill-name>/SKILL.md`

## Status

Still private while the first batch of skills is being tested and tightened up.

## License

MIT — see [LICENSE](LICENSE).
