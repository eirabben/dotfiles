---
name: check-updates
description: Check a project's dependencies, runtimes and tools for available updates. Use for outdated packages or dependency freshness checks.
---

Keep the check read-only. Identify manifests, lockfiles, workspace roots,
runtime pins and project wrappers such as DDEV or Devbox. Use the installed
package manager and its version's supported reporting commands. Examples:

- JavaScript: `npm outdated --json`, `pnpm outdated --format json`,
  `bun outdated` or the installed Yarn version's equivalent.
- PHP: `composer outdated --direct --format=json`.
- Python: `poetry show --outdated` or `pip list --outdated --format=json`
  inside the project's environment.
- Go: `go list -mod=readonly -m -u -json all` if safe for the checkout.
- Ruby, Rust, Dart: `bundle outdated`, `cargo outdated` if installed, `dart pub outdated`.
- Homebrew: `HOMEBREW_NO_AUTO_UPDATE=1 brew outdated` when requested.

Skip any check that would install tools, update dependencies or rewrite project
files. Some commands exit nonzero when updates exist; inspect the output.
Use available dependency advisory reports when relevant. Avoid sending private
package metadata to unapproved services.

Group by ecosystem. Show installed, compatible and latest versions where known,
distinguishing routine updates from major migrations. Prioritize relevant
advisories and deprecations. Report failed or skipped checks explicitly.
