#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
source "$CURRENT_DIR/shared.sh"

set_tmux_option "@pomodoro-notified" "$(date +%s)"
mode=$1
streak=$(get_tmux_option "@pomodoro-streak" "0")

if [[ "$mode" == "work" ]]; then
	tmux display-menu -T "#[fg=#26a69a,bold] Pomodoro #$((streak + 1)) Complete! " \
		"Take Break (${BREAK_MINS}m)" b "run-shell \"$CURRENT_DIR/toggle.sh start-break\"" \
		"" "" "" \
		"Cancel Streak" c "run-shell \"$CURRENT_DIR/toggle.sh stop\""
elif [[ "$mode" == "break" ]]; then
	tmux display-menu -T "#[fg=#26a69a,bold] Break Over! Streak: $streak " \
		"Continue Work (${WORK_MINS}m)" w "run-shell \"$CURRENT_DIR/toggle.sh start-work\"" \
		"" "" "" \
		"Cancel Streak" c "run-shell \"$CURRENT_DIR/toggle.sh stop\""
fi
