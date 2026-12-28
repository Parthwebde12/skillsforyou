---
name: assumption-audit
description: Surface hidden assumptions, edge cases, and blocking decisions before writing code. Use when a request is ambiguous, underspecified, or could reasonably be implemented in more than one way.
---

# Assumption Audit

Most wasted agent turns come from building the right solution to the wrong assumption. Spend 15 seconds auditing assumptions before writing code.

## When to Run

- The request leaves out key details (target platform, auth model, backward compatibility, data shape, or scope).
- Multiple valid architectures or libraries exist.
- A change is irreversible or externally visible (deleting data, changing public APIs, pushing to a remote).

## Protocol

Before editing files, list **up to 3 assumptions** concisely:

1. **Assumed:** State the default you would pick if the user says "just go ahead."
2. **Risk:** What breaks or gets wasted if that assumption is wrong?
3. **Decision needed:** Ask *only* the question(s) that actually block or change the implementation—skip trivial yes/no checks.

## Example

> Before I edit the API:
> - **Assumed:** Soft-deleting records (`deleted_at`) rather than hard-deleting rows.
> - **Risk:** Existing unique constraints or queries may still return soft-deleted items.
> - **Confirm:** Soft delete or permanent delete?

## Anti-Patterns

- Dumping a 10-question interview for a straightforward task.
- Silently guessing on irreversible or high-cost choices.
- Asking about preferences that don't meaningfully change the outcome (pick the repo's existing convention instead).
