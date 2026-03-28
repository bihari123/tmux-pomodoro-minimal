#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
source "$CURRENT_DIR/shared.sh"

action="${1:-toggle}"

kill_tick() {
	local pid=$(get_tmux_option "@pomodoro-pid" "")
	[[ -n "$pid" ]] && kill "$pid" 2>/dev/null
	set_tmux_option "@pomodoro-pid" ""
}

start_session() {
	local mode=$1
	local mins=$2
	kill_tick
	local end=$(( $(date +%s) + mins * 60 ))
	set_tmux_option "@pomodoro-status" "$mode"
	set_tmux_option "@pomodoro-end" "$end"
	set_tmux_option "@pomodoro-notified" "0"
	tmux run-shell -b "$CURRENT_DIR/tick.sh"
	tmux display-message "Pomodoro: ${mode} session started (${mins}m)"
}

stop_session() {
	kill_tick
	set_tmux_option "@pomodoro-status" "off"
	set_tmux_option "@pomodoro-end" ""
	set_tmux_option "@pomodoro-streak" "0"
	set_tmux_option "@pomodoro-notified" "0"
	tmux display-message "Pomodoro: stopped, streak reset"
}

case "$action" in
	start)
		work=${2:-$WORK_MINS}
		rest=${3:-$BREAK_MINS}
		set_tmux_option "@pomodoro-work-mins" "$work"
		set_tmux_option "@pomodoro-break-mins" "$rest"
		start_session "work" "$work"
		;;
	start-work)
		start_session "work" "$(get_tmux_option "@pomodoro-work-mins" "$WORK_MINS")"
		;;
	start-break)
		streak=$(get_tmux_option "@pomodoro-streak" "0")
		set_tmux_option "@pomodoro-streak" "$(( streak + 1 ))"
		start_session "break" "$(get_tmux_option "@pomodoro-break-mins" "$BREAK_MINS")"
		;;
	stop)
		stop_session
		;;
esac
