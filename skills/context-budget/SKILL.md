---
name: context-budget
description: Keep AI coding agent sessions lean and high-signal. Use when a session is growing long, before reading large files or logs, when summarizing command output, or when handing off work to a fresh session.
---

# Context Budget

Every token in the conversation window costs attention, latency, and accuracy. Treat context like RAM: load only what the current step needs, summarize what you learn, and evict noise early.

## Core Rules

1. **Search before reading.** Locate exact files and line ranges with targeted search before opening full files. Read only the relevant slice.
2. **Never dump raw output.** For long test logs, build errors, or command outputs, extract the failing lines, file paths, and error summary—not the entire stream.
3. **Batch independent lookups.** Read related files in parallel in a single turn rather than one file per turn.
4. **Summarize and move on.** After investigating a subsystem, distill the key facts (entry points, contracts, gotchas) into a few bullet points. Don't re-read files you already understand unless they changed.
5. **Respect stop signals.** Once you have enough evidence to act, stop exploring and start implementing or answering.

## When Context Gets Crowded

If the session spans multiple unrelated tasks or repeated large tool outputs:
- Write a compact **handoff note**:
  - **Goal:** One sentence describing the remaining work.
  - **Done:** Bullet list of verified changes (with file paths).
  - **Next step:** The exact next command or edit.
  - **Open risks:** Anything unverified or blocked.
- Recommend starting a fresh session or compacting before continuing.

## Anti-Patterns

- Reading entire lockfiles, generated bundles, or vendor directories.
- Re-running noisy commands without filtering (`| Select-Object -First 40`, `--quiet`, etc.).
- Exploring tangentially related modules "just in case."
