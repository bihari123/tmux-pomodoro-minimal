#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
source "$CURRENT_DIR/shared.sh"

status=$(get_tmux_option "@pomodoro-status" "off")

if [[ "$status" == "off" ]]; then
	tmux command-prompt \
		-p "Work mins:,Break mins:" \
		-I "$WORK_MINS,$BREAK_MINS" \
		"run-shell \"$CURRENT_DIR/toggle.sh start '%1' '%2'\""
else
	"$CURRENT_DIR/toggle.sh" stop
fi
