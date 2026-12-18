[private]
default:
    @just --list

# Check this Mac's setup and show pending changes
doctor:
    @bash script/doctor.sh

# Validate source files without applying them
check:
    #!/usr/bin/env bash
    set -euo pipefail
    for file in script/*.sh dot_config/gh-dash/executable_open-in-rex; do
        /bin/bash -n "$file"
        shellcheck "$file"
    done
    for file in dot_config/fish/*.fish dot_config/fish/*/*.fish; do
        fish --no-config -n "$file"
    done
    echo 'Bash and Fish syntax and ShellCheck OK'
    chezmoi -S "$PWD" status >/dev/null
    chezmoi -S "$PWD" execute-template -f dot_config/git/config.tmpl | git config --file - --list >/dev/null
    # Render the installation branch even if gh-dash is already present.
    data=$(mktemp -d)
    trap 'rmdir "$data"' EXIT
    for file in .chezmoiscripts/*.sh.tmpl; do
        hook=$(XDG_DATA_HOME="$data" chezmoi -S "$PWD" execute-template -f "$file")
        /bin/bash -n <<< "$hook"
        shellcheck - <<< "$hook"
    done
    echo 'chezmoi rendering, Git config and hook checks OK'
