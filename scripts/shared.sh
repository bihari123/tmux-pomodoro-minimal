get_tmux_option() {
	local option=$1
	local default_value=$2
	local option_value=$(tmux show-option -gqv "$option")
	if [ -z "$option_value" ]; then
		echo "$default_value"
	else
		echo "$option_value"
	fi
}

set_tmux_option() {
	tmux set-option -gq "$1" "$2"
}

SCRIPTS_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
WORK_MINS=$(get_tmux_option "@pomodoro-work-mins" "90")
BREAK_MINS=$(get_tmux_option "@pomodoro-break-mins" "25")
