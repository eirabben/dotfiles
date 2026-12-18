#!/bin/bash

set -euo pipefail

if [[ -x /opt/homebrew/bin/brew ]]; then
	echo 'Homebrew is already installed at /opt/homebrew/bin/brew.'
	exit 0
fi

# Check curl's exit status before executing any downloaded content.
installer=$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)
if [[ -z "$installer" ]]; then
	echo 'The Homebrew installer download was empty.' >&2
	exit 1
fi
/bin/bash -c "$installer"
