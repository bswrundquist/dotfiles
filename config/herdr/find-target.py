#!/usr/bin/env python3
"""Jump to a workspace, pane, or agent in the Herdr session that opened this popup."""
import json
import os
import socket
import subprocess
import sys


def request(method, **params):
    with socket.socket(socket.AF_UNIX) as client:
        client.connect(os.environ["HERDR_SOCKET_PATH"])
        message = {"id": "finder", "method": method, "params": params}
        client.sendall(json.dumps(message).encode() + b"\n")
        with client.makefile("rb") as stream:
            reply = json.loads(stream.readline())
    if "error" in reply:
        raise RuntimeError(reply["error"]["message"])
    return reply["result"]


def rows(snapshot, mode):
    spaces = {w["workspace_id"]: w["label"] for w in snapshot["workspaces"]}
    tabs = {t["tab_id"]: t["label"] for t in snapshot["tabs"]}
    if mode == "workspaces":
        yield from spaces.items()
        return
    for pane in snapshot["agents" if mode == "agents" else "panes"]:
        fields = [
            spaces.get(pane["workspace_id"]), tabs.get(pane["tab_id"]),
            pane.get("name"), pane.get("agent") or "shell", pane.get("agent_status") if pane.get("agent") else "",
            pane.get("label"), pane.get("terminal_title_stripped"), pane.get("foreground_cwd"),
        ]
        yield pane["pane_id"], "  ·  ".join(field for field in fields if field)


def main():
    mode = sys.argv[1]
    snapshot = request("session.snapshot")["snapshot"]
    choices = [f"{target}\t{' '.join(label.split())}\n" for target, label in rows(snapshot, mode)]
    picked = subprocess.run(
        ["fzf", "--layout=reverse", "--delimiter=\t", "--with-nth=2..",
         "--no-multi", "--prompt", f"{mode.capitalize()}> ", "--bind", "ctrl-j:down,ctrl-k:up",
         "--header", "Type to filter · Enter to jump · Esc to cancel"],
        input="".join(choices), text=True, stdout=subprocess.PIPE,
    )
    if picked.returncode in (1, 130):
        return
    picked.check_returncode()
    target = picked.stdout.split("\t", 1)[0]
    if mode == "workspaces":
        request("workspace.focus", workspace_id=target)
    else:
        request("pane.focus", pane_id=target)


if __name__ == "__main__":
    main()
