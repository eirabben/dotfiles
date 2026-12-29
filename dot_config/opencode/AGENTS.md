# Global instructions

## Coding

- Follow the project's conventions and keep changes focused on the request.
- Run relevant tests or checks. Report what passed, what failed, and anything
  you couldn't verify.

## Review

- For substantial code changes, ask one independent `reviewer` (in Claude Code,
  a fresh general-purpose subagent) to inspect the diff against the request before finishing. Include the verification results.
  Skip routine edits and unchanged work already reviewed. If the project has
  its own review process, use that instead.
- Ask for actionable bugs, regressions, unnecessary complexity and missing
  tests. Check findings against the code, fix confirmed issues and rerun
  relevant checks.

## Environment

- Edit chezmoi-managed dotfiles in `~/.local/share/chezmoi`. Never edit the
  generated copies in `~` directly.
- Before accessing `homeserver` or `vps` from any project, read and follow
  `~/Code/Repos/homelab/AGENTS.md`.

## Secrets

- Secrets for agents (API tokens and the like) are in the **Agents** vault of
  Eirik's personal 1Password account. Read them with:
  `op read --account my.1password.com "op://Agents/<item>/<field>"`
- Only read from the Agents vault. If a secret isn't there, ask Eirik instead of
  searching other vaults.
- `op` asks Eirik to approve in 1Password. Say why you need the secret before
  running it.
- Never print, log, commit or write a secret to a file. Pass it straight to the
  command that needs it, e.g. `TOKEN=$(op read …) some-command`.
