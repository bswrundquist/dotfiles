#!/bin/bash
set -eu

pane=${HERDR_ACTIVE_PANE_ID:?Missing focused pane}
herdr_bin=${HERDR_BIN_PATH:-herdr}

IFS= read -er -p "Agent name (e.g. code-review, Enter to cancel): " name || exit 0
[[ -n "$name" ]] || exit 0
if ! "$herdr_bin" agent rename "$pane" "$name" >/dev/null; then
    read -r -p "Press Enter to close." || true
    exit 1
fi
