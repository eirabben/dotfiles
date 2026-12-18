#!/usr/bin/env bash

set -euo pipefail

fish_path=/opt/homebrew/bin/fish
if [[ ! -x "$fish_path" ]]; then
	echo 'Fish is missing. Run brew install fish first.' >&2
	exit 1
fi

# Check the account, since $SHELL can still reflect a previous login.
user=$(id -un)
login_shell=$(dscl . -read "/Users/$user" UserShell)
# Only a missing entry (grep status 1) should cause an append.
grep -Fxq "$fish_path" /etc/shells || {
	[[ $? == 1 ]] || exit 1
	printf '%s\n' "$fish_path" | sudo tee -a /etc/shells >/dev/null
}

if [[ "$login_shell" == "UserShell: $fish_path" ]]; then
	echo 'Fish is already the login shell.'
else
	chsh -s "$fish_path"
fi
