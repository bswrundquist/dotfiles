#!/bin/bash
set -eu

case "${1:-}" in
    codex|claude) agent=$1 ;;
    *) echo "Usage: $0 {codex|claude}" >&2; exit 2 ;;
esac

herdr_bin=${HERDR_BIN_PATH:-herdr}
workspace=${HERDR_ACTIVE_WORKSPACE_ID:?Missing workspace for new agent tab}
directory=${HERDR_ACTIVE_PANE_CWD:-$PWD}

notify_failure() {
    "$herdr_bin" notification show "$agent tab setup failed" --body "$1" >&2 || true
    exit 1
}

created=$("$herdr_bin" tab create --workspace "$workspace" --cwd "$directory" --focus) ||
    notify_failure "Could not create the tab."
pane=$(jq -er '.result.root_pane.pane_id' <<< "$created") ||
    notify_failure "Could not identify the new tab's top pane."
"$herdr_bin" pane split --pane "$pane" --direction down --ratio 0.62 --cwd "$directory" --no-focus ||
    notify_failure "Could not add the lower shell."
"$herdr_bin" pane run "$pane" "$agent" ||
    notify_failure "Could not launch $agent in the upper pane."
