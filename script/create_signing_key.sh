#!/usr/bin/env bash

# Create this Mac's commit signing key. It has no passphrase, so register it on
# GitHub as a signing key only: it must never give access to anything.
set -euo pipefail

key=$HOME/.ssh/signing
if [[ -e $key ]]; then
	echo "$key already exists."
else
	mkdir -p "$HOME/.ssh"
	chmod 700 "$HOME/.ssh"
	ssh-keygen -q -t ed25519 -N '' -C "git signing $(hostname -s)" -f "$key"
	echo "Created $key."
fi

echo
echo 'Add this public key at https://github.com/settings/ssh/new'
echo 'with key type "Signing Key" (not "Authentication Key"):'
echo
cat "$key.pub"
echo
echo 'Then run chezmoi apply to start signing with it.'
