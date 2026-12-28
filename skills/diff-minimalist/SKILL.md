---
name: diff-minimalist
description: Enforce surgical, minimal, easy-to-review code changes. Use whenever editing existing code, fixing bugs, or adding small features in an active codebase.
---

# Diff Minimalist

The best change is the smallest correct change that solves the user's request and fits the repository's existing style.

## Core Rules

1. **Touch only what the task requires.** No drive-by refactors, renames, comment cleanups, or formatting sweeps in unrelated lines or files.
2. **Reuse before creating.** Check for existing helpers, types, utilities, and patterns in the repo before introducing new abstractions.
3. **Match local conventions.** Follow the surrounding file's naming, error handling, imports, and formatting—even if you would write it differently from scratch.
4. **No speculative flexibility.** Don't add config flags, extra parameters, fallback branches, or extension points nobody asked for.
5. **Keep edits reviewable.** If a fix starts sprawling across unrelated files, pause and confirm whether the user wants a broader refactor.

## Pre-Finish Diff Check

Before declaring the task done, mentally (or via `git diff --stat`) check every changed line:
- Does this line directly serve the user's request?
- Did I accidentally reformat untouched code or leave debug output behind?
- If I noticed a separate issue, mention it briefly in the reply instead of silently fixing it in the same diff.

## Anti-Patterns

- Converting a whole file's style (quotes, semicolons, indentation) while fixing a one-line bug.
- Deleting "unused-looking" code outside the scope of the change.
- Wrapping a simple, single-use operation in a new helper or class.
