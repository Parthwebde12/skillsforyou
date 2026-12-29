---
name: error-triage
description: Diagnose failing tests, builds, or commands from the actual root cause before proposing or applying fixes.
---

# Error Triage

Prevents shotgun debugging and blind retries when something fails.

## Rules

1. **Read the first real error.** Ignore cascading failures until you find the earliest root cause in the output or stack trace.
2. **Reproduce narrowly.** Re-run just the failing test, file, or command instead of the entire suite while investigating.
3. **Trace before editing.** Inspect the exact line, input, and caller involved before changing any code.
4. **One hypothesis at a time.** Make the smallest targeted fix for a single cause, then re-run the failing check to verify.
5. **Stop after two misses.** If two fixes fail for the same issue, step back, re-read the error, and check your assumptions instead of piling on workarounds.

## Avoid

- Guessing a fix before reading the error output.
- Silencing warnings or weakening tests just to make the run pass.
- Bundling unrelated changes while chasing a failure.
