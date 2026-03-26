#!/usr/bin/env bash

status=$(tmux show-option -gqv "@pomodoro-status")
[[ -z "$status" || "$status" == "off" ]] && exit 0

end=$(tmux show-option -gqv "@pomodoro-end")
streak=$(tmux show-option -gqv "@pomodoro-streak")
streak=${streak:-0}

now=$(date +%s)
remaining=$(( end - now ))
(( remaining < 0 )) && remaining=0

mins=$(( remaining / 60 ))
secs=$(( remaining % 60 ))

if [[ "$status" == "work" ]]; then
	printf '#[fg=#26a69a,bold] W %02d:%02d [%d] #[default]' "$mins" "$secs" "$streak"
else
	printf '#[fg=#ff5252,bold] B %02d:%02d [%d] #[default]' "$mins" "$secs" "$streak"
fi
