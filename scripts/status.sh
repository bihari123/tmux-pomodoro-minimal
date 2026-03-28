#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

status=$(tmux show-option -gqv "@pomodoro-status")
[[ -z "$status" || "$status" == "off" ]] && exit 0

end=$(tmux show-option -gqv "@pomodoro-end")
streak=$(tmux show-option -gqv "@pomodoro-streak")
streak=${streak:-0}

now=$(date +%s)
remaining=$(( end - now ))

if (( remaining <= 0 )); then
	remaining=0
	last_notified=$(tmux show-option -gqv "@pomodoro-notified")
	last_notified=${last_notified:-0}
	if (( now - last_notified >= 5 )); then
		tmux set-option -gq "@pomodoro-notified" "$now"
		tmux run-shell -b "$CURRENT_DIR/notify.sh $status"
	fi
	if [[ "$status" == "work" ]]; then
		printf '#[fg=#26a69a,bold] W DONE [%d] #[default]' "$streak"
	else
		printf '#[fg=#ff5252,bold] B DONE [%d] #[default]' "$streak"
	fi
else
	mins=$(( remaining / 60 ))
	secs=$(( remaining % 60 ))
	if [[ "$status" == "work" ]]; then
		printf '#[fg=#26a69a,bold] W %02d:%02d [%d] #[default]' "$mins" "$secs" "$streak"
	else
		printf '#[fg=#ff5252,bold] B %02d:%02d [%d] #[default]' "$mins" "$secs" "$streak"
	fi
fi
