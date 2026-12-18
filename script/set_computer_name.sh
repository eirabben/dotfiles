#!/usr/bin/env bash

set -euo pipefail

read -r -p 'Computer name: ' computer_name
read -r -p 'Host name (e.g. mac-mini): ' host_name

if [[ -z "$computer_name" ]]; then
	echo 'Computer name cannot be empty.' >&2
	exit 1
fi
# LocalHostName is a single Bonjour label; macOS adds .local itself.
if [[ ! "$host_name" =~ ^[a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?$ ]]; then
	echo 'Use 1–63 letters, digits or hyphens, with no leading or trailing hyphen.' >&2
	exit 1
fi

set_name() {
	local key=$1 value=$2 current
	if current=$(scutil --get "$key" 2>/dev/null) && [[ "$current" == "$value" ]]; then
		return 0
	fi
	sudo scutil --set "$key" "$value"
}

set_name ComputerName "$computer_name"
set_name HostName "$host_name"
set_name LocalHostName "$host_name"
