#!/usr/bin/env bash
# check invokes the diagnostic functions by name.
# shellcheck disable=SC2329
set -euo pipefail

machine=$(chezmoi execute-template '{{ .machine }}')
case $machine in
	work|personal) echo "Mac profile: $machine" ;;
	*) echo 'Expected a work or personal chezmoi profile.' >&2; exit 1 ;;
esac

failed=0
check() {
	local label=$1
	shift
	if "$@"; then
		echo "OK    $label"
	else
		echo "FAIL  $label"
		failed=1
	fi
}

login_shell() {
	local fish=/opt/homebrew/bin/fish
	[[ -x $fish ]] && grep -Fxq "$fish" /etc/shells &&
		[[ $(dscl . -read "/Users/$(id -un)" UserShell) == "UserShell: $fish" ]]
}

packages() {
	local files=(Brewfile)
	if [[ -f Brewfile.$machine ]]; then files+=("Brewfile.$machine"); fi
	cat "${files[@]}" | HOMEBREW_NO_AUTO_UPDATE=1 brew bundle check --no-upgrade --verbose --file=-
}

signing() {
	[[ $(git config --bool commit.gpgsign) == true &&
		$(git config gpg.format) == ssh &&
		-f $(git config --path user.signingkey) ]] || return 1
	# With no program set, git signs with ssh-keygen and this Mac's own key.
	local program
	program=$(git config --path gpg.ssh.program) || return 0
	[[ -x $program ]]
}

github() {
	gh auth status --active --hostname github.com >/dev/null 2>&1
}

check 'Fish registered as login shell' login_shell
check 'Brewfile dependencies installed' packages
check 'GitHub CLI authenticated on github.com' github
check 'Rex CLI on PATH' test -n "$(type -P rex)"
check 'Git SSH signing configured' signing

if [[ $(git config --path user.signingkey) != "$HOME/.ssh/signing" ]]; then
	echo 'INFO  Commits are signed through 1Password. See script/create_signing_key.sh'
fi

pending=$(chezmoi -S "$PWD" status)
if [[ -n $pending ]]; then
	printf 'Pending chezmoi changes (see chezmoi diff):\n%s\n' "$pending"
else
	echo 'OK    No pending chezmoi changes'
fi
exit "$failed"
