#!/bin/bash
set -eu

event=${HERDR_PLUGIN_EVENT_JSON:?Missing worktree event}
# Opening a worktree that already has a workspace just returns to its layout.
if jq -e '.data.already_open == true' <<< "$event" >/dev/null; then
    exit 0
fi

directory=$(jq -er '.data.worktree.path' <<< "$event")
branch=$(jq -er '.data.worktree.branch // empty' <<< "$event") ||
    branch=$(git -C "$directory" rev-parse --short HEAD)
herdr_bin=${HERDR_BIN_PATH:-herdr}
pane=${HERDR_PANE_ID:?Missing worktree pane}
tab=${HERDR_TAB_ID:?Missing worktree tab}

"$herdr_bin" tab rename "$tab" "$branch"
"$herdr_bin" pane rename "$pane" "$branch"
"$herdr_bin" pane split --pane "$pane" --direction down --ratio 0.62 --cwd "$directory" --no-focus
"$herdr_bin" pane run "$pane" codex
