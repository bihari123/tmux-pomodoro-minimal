# tmux-pomodoro-minimal

A minimal pomodoro timer plugin for tmux.

## Features

- Configurable work/break durations via interactive prompt
- Status bar countdown with streak tracking
- Notification menu at session boundaries with options to take a break, continue work, or cancel
- No external dependencies

## Installation

### With TPM

Add to your `.tmux.conf`:

```bash
set -g @plugin 'bihari123/tmux-pomodoro-minimal'
```

### Manual

Clone the repo and add to your `.tmux.conf`:

```bash
run-shell "/path/to/tmux-pomodoro-minimal/pomodoro.tmux"
```

## Usage

**Start:** `prefix + F12` — prompts for work and break minutes (defaults: 90m / 25m)

**Stop:** `prefix + F12` again — stops timer and resets streak

When a work session ends, a menu appears:
- **Take Break** — starts the break timer
- **Cancel Streak** — stops and resets

When a break ends:
- **Continue Work** — starts the next work session
- **Cancel Streak** — stops and resets

## Status Bar

During a session, the status bar shows:
- Work: `W 89:59 [3]` (green) — minutes remaining and streak count
- Break: `B 24:59 [3]` (red)

## Configuration

```bash
set -g @pomodoro-key "F12"          # keybinding (default: F12)
set -g @pomodoro-work-mins "90"     # work duration (default: 90)
set -g @pomodoro-break-mins "25"    # break duration (default: 25)
set -g status-interval 1            # optional: smooth countdown
```

## Requirements

- tmux 3.0+ (uses `display-menu`)

## License

MIT
