#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
source "$CURRENT_DIR/shared.sh"

trap 'exit 0' TERM
set_tmux_option "@pomodoro-pid" "$$"

while true; do
	sleep 1

	status=$(get_tmux_option "@pomodoro-status" "off")
	[[ "$status" == "off" ]] && exit 0

	end=$(get_tmux_option "@pomodoro-end" "0")
	now=$(date +%s)

	if (( now >= end )); then
		"$CURRENT_DIR/notify.sh" "$status"
		exit 0
	fi
done
