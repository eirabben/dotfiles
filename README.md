# Dotfiles

Personal macOS dotfiles managed with [chezmoi](https://www.chezmoi.io/).
Targets Apple Silicon (`/opt/homebrew`).

## Configs

- **Fish** — shell (vi key bindings), with [Starship](https://starship.rs) prompt and [zoxide](https://github.com/ajeetdsouza/zoxide) as `cd`
- **Rex** — terminal and multiplexer ([docs](https://www.superlogical.com/rex/docs))
- **Neovim** — editor ([LazyVim](https://www.lazyvim.org))
- **Ghostty** — fallback terminal
- **Git**

Package installation is driven by the [`Brewfile`](Brewfile), including Rex
and its CLI (`rex-app`).

## New machine setup

1. **Install Homebrew** (or run [`script/install_brew.sh`](script/install_brew.sh)):

   ```sh
   installer=$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh) &&
     test -n "$installer" && /bin/bash -c "$installer"
   ```

   Once installation succeeds, put Homebrew on `PATH` in the current Zsh or Bash session:

   ```sh
   eval "$(/opt/homebrew/bin/brew shellenv)"
   ```

2. **Set up 1Password.** Install the app and the CLI:

   ```sh
   brew install --cask 1password 1password-cli
   ```

   Sign in to the personal account (`my.1password.com`) and turn on **Settings ›
   Developer › Use the SSH agent** and **Integrate with 1Password CLI**. The
   terminal needs **Full Disk Access** (for Rex: **Rex Server**), or the CLI
   can't see the app.

   SSH logins use the **Personal SSH key** item (Personal vault), so there's no
   key to create for them. When 1Password offers to edit
   `~/.ssh/config`, decline; chezmoi manages it. To authorize the key on a new
   server, add `~/.ssh/personal.pub` to its `~/.ssh/authorized_keys`.

   On a work Mac, also sign in to the twoday account (`twoday.1password.eu`).
   Its Employee vault holds **Work SSH key** (work servers) and **Work GitHub
   SSH key** (GitHub). All SSH goes through 1Password's agent. The only
   private key in `~/.ssh` is the signing-only key from step 4.

3. **Install chezmoi and apply this repo.** `chezmoi init` prompts for git
   name/email and whether this is a personal or work Mac, then applies:

   ```sh
   brew install chezmoi
   chezmoi init --apply https://github.com/eirabben/dotfiles.git
   ```

   On `apply`, a chezmoi hook automatically runs `brew bundle` to install
   everything in the `Brewfile` (packages, casks, and fonts), plus
   `Brewfile.work` on a work Mac.

4. **Run the remaining one-time setup scripts** (in [`script/`](script/), not
   run automatically):

   ```sh
   cd "$(chezmoi source-path)"
   ./script/change_shell.sh          # make fish the default shell
   ./script/set_computer_name.sh     # set the machine's hostname
   ./script/create_signing_key.sh    # create this Mac's commit signing key
   ```

   The signing key has no passphrase, so agents can commit without an approval in
   1Password. Add the public key it prints to GitHub **as a signing key**, never
   as an authentication key, then run `chezmoi apply`. Until then, commits are
   signed through 1Password. If a Mac is lost, delete its key on GitHub.

   Then give opencode its secrets (see [Secrets for opencode](#secrets-for-opencode)).

## Day-to-day

From the dotfiles repo, run `just check` to validate Bash and Fish syntax,
render the current chezmoi profile and parse its Git config. It also runs
ShellCheck on the Bash scripts and rendered installation hooks.
Run `just doctor` to check the login shell, installed packages, GitHub CLI
authentication (contacts github.com), Rex CLI and Git signing settings.
Pending chezmoi changes are informational. Neither command applies changes,
installs packages or upgrades software.

```sh
chezmoi diff             # preview pending changes
chezmoi apply            # apply changes to the home directory
chezmoi edit <file>      # edit a managed file
chezmoi re-add           # pull external edits back into the source
```

To add a package, add it to the `Brewfile` (every Mac) or `Brewfile.work` (work
Mac only), then run `chezmoi apply` to install it:

```sh
brew bundle add --cask <name> --file ~/.local/share/chezmoi/Brewfile.work
```

Leave out `--cask` for command-line tools. Don't use `brew bundle dump`: it
merges everything into one file. Editing either file re-triggers the
`brew bundle` hook on the next `chezmoi apply`. It only installs: remove dropped
packages with `brew bundle remove` and `brew uninstall`.

Configs that used to be managed are listed in [`.chezmoiremove`](.chezmoiremove),
so `chezmoi apply` deletes them from `~`.

### Neovim plugin versions

`lazy-lock.json` records the plugin revisions shared by both Macs. Topgrade's
`vim` step is disabled for both Vim and Neovim so `up` leaves plugins alone.

- **Update on one Mac:** run `:Lazy update`, restart Neovim and test the
  changes. Then run `chezmoi re-add ~/.config/nvim/lazy-lock.json` and review
  and commit `dot_config/nvim/lazy-lock.json` in the dotfiles repo.
- **Restore on the other Mac:** after pulling and applying the dotfiles, run
  `:Lazy restore` and restart Neovim. Applying the lockfile alone doesn't
  change existing plugin checkouts.

## Cheatsheet

### Moving around

| Keys / command | Action |
|---|---|
| `Alt h/j/k/l` | Move between Rex panes (left/right moves to the next tab at the edge) |
| `Ctrl h/j/k/l` | Move between nvim splits |
| `project` | Set up the current Rex session for the current folder: nvim here, lazygit in tab 2, opencode and a shell side by side (3/4 and 1/4) in tab 3 |
| `project <name>` | Rename the current Rex session and launch the same tools in the current folder |
| `project <name> <directory>` | Create and select a new Rex session with that layout, e.g. `project notes ~/Code/Sites/notes-os` |
| `cd <query>` / `cdi` | zoxide jump / interactive picker |
| `Ctrl r` | Search history (atuin) |
| `Ctrl t` / `Alt c` | fzf: insert file / cd into directory |
| `fe` | Fuzzy-find files and open in nvim |
| `y` | yazi file manager; `cd`s to where you quit |

### Rex

On a Mac with a manually installed `/Applications/Rex.app`, run
`brew install --cask --adopt rex-app` before the first `chezmoi apply` with
this cask. Homebrew only adopts an identical app. If it refuses, check the
installed and cask versions before proceeding. Fresh installs need no migration.

Configured in [`dot_config/rex/init.lua`](dot_config/rex/init.lua). After
`chezmoi apply`, run `rex config reload`. Tabs show opencode's state
(working, waiting for you, done) without any extra setup.

### Secrets for opencode

Secrets for opencode's agents and MCP servers live in the **Agents** vault in
1Password.

MCP servers get theirs as environment variables of opencode's background
service, set once per Mac. They're stored in `~/.config/opencode/service.json`
(readable only by you, not part of this repo):

```sh
opencode service set env HA_MCP_URL (op read --account my.1password.com "op://Agents/Home Assistant MCP/credential")
```

Setting one stops the service; the next opencode starts it with the new value.
Run it from your own terminal, not from an agent: stopping the service kills
the agent's command before the value is saved. Use it in `opencode.jsonc` as
`"{env:NAME}"`.

These variables only reach config `{env:…}` substitutions. Agent shell
commands don't see them.

Agents read other secrets with `op read --account my.1password.com
"op://Agents/<item>/<field>"`, which asks you to approve in 1Password.

### Abbreviations

Fish abbreviations expand inline when you press space. Run `abbr` to list all.

| Prefix | Expands to |
|---|---|
| `g…` | git: `gs` status, `ga`/`gaa` add, `gcm` commit -m, `gp`/`gpf` push, `gl` pull, `gd`/`gds` diff, `gsw`/`gswc` switch, `glog`, `gst`/`gstp` stash |
| `dd…` | ddev: `dds` start, `ddx` stop, `ddr` restart, `ddsh` ssh, `ddc` craft, `ddci`/`ddcu`/`ddciu`, `ddcq` queue, `ddim`/`ddex` db import/export |
| `db…` / `dpc` | devbox: `dbx`, `dpc` php craft, `dbc` composer, `dbn` npm, `dbp` pnpm |
| `dc…` | docker compose: `dc`, `dcu` up -d, `dcd` down, `dcl` logs -f; `dps` docker ps |
| `b…` / `cz…` | brew (`bi`, `bs`, `bu`), chezmoi (`czd`, `cza`, `cze`) |
| `up` | `topgrade`: update brew, nvim plugins, npm/pnpm/composer globals, tldr pages and more |

Other tools: `gh dash` for a dashboard of your GitHub PRs and issues
([gh-dash](https://www.gh-dash.dev); gh extensions are listed in
[`.chezmoiscripts/run_after_gh-extensions.sh.tmpl`](.chezmoiscripts/run_after_gh-extensions.sh.tmpl);
on a PR or issue, `Ctrl g` opens the repo's clone under `~/code` in lazygit in a
new Rex tab, `Ctrl e` in nvim; if no clone is found, a single matching linked
worktree is used. For multiple worktrees, use `project <name> <path>`),
`tldr <cmd>` for quick examples, `dust` for disk usage per
folder, `duf` for disk overview, `y` for Yazi.

Use `xh` for HTTP and `xhs` for HTTPS in place of HTTPie's `http` and `https`.
For example, `xh :3000/api page==2` queries a local API. Add `--curl` to
print the equivalent curl command. HTTP errors give a nonzero exit by default.

Git diffs, `git log -p` and lazygit use [delta](https://github.com/dandavison/delta)
(`n`/`N` jumps between files in the pager). In lazygit, `|` switches to
[difftastic](https://difftastic.wilfred.me.uk), which compares syntax instead of lines.
