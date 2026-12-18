---
name: code-review
description: Review a branch, working tree or specified diff for concrete defects, regressions and missing tests. Use for a requested code review or independent implementation review.
---

Review only. Leave files, Git state and remote discussions untouched.

1. Identify the requested scope and requirements. Check `git status --short --branch`.
   For current work, inspect staged and unstaged diffs and relevant untracked
   source files. Avoid secrets and generated artifacts. For a branch, use the
   requested base, the PR target, or the repository default branch, in that order.
   Read `git diff <base>...HEAD`. If the base is unclear, say so. State what
   was included, especially if the branch also has uncommitted changes.
2. Inspect affected callers, tests and surrounding code. Trace realistic failure
   cases against the requirements. Check edge cases, error handling, permissions,
   data integrity and unnecessary complexity where relevant. Consider supplied
   test results and distinguish observed failures from reasoning about the code.
3. Lead with actionable findings, most serious first. Give `file:line`, the
   trigger, impact and smallest useful fix or regression test. Skip speculative
   concerns and style preferences. Flag missing coverage for concrete risks.
4. If there are no findings, say so. Mention any meaningful gaps in verification.
