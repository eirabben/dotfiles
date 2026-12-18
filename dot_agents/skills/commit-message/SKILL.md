---
name: commit-message
description: Draft a Git commit message for staged changes or, if nothing is staged, working tree changes. Use when asked for a message or commit summary.
---

Read `git status --short`, then `git diff --cached`. If nothing is staged,
use `git diff` and inspect relevant untracked source files. Respect requested
exclusions. Skip secrets. Do not stage or commit anything.

Check recent subjects with `git log -10 --format=%s` when history exists.
Match the repository's language and conventions, including type and scope if
used. Write an imperative subject of at most 72 characters. Add a blank line
and a short body only when the motivation or consequences need explanation.

Return the message as plain text. If there are no changes, say so. For unrelated
changes, suggest separate messages unless asked for one message only.
