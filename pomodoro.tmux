#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

default_key="F12"
key=$(tmux show-option -gqv "@pomodoro-key")
key=${key:-$default_key}

tmux set-option -gq "@pomodoro-status" "off"
tmux set-option -gq "@pomodoro-streak" "0"

tmux bind-key "$key" run-shell "$CURRENT_DIR/scripts/prompt.sh"

current_right=$(tmux show-option -gqv "status-right")
current_length=$(tmux show-option -gqv "status-right-length")
tmux set-option -g status-right-length "$(( current_length + 20 ))"
tmux set-option -g status-right "#($CURRENT_DIR/scripts/status.sh) ${current_right}"
