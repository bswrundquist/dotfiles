# Dotfiles

Apply the dotfiles from the repository root.

```bash
make switch
```

## Shortcuts

`+` means hold keys together. Spaces mean press keys in sequence. For example,
`Ctrl+A Shift+C` means press Ctrl+A, release, then press Shift+C. In the
Neovim and Emacs rows, `Space` means the space bar. For shell commands, type the command at the Zsh prompt and press Enter.

| Tool or mode | Action | Shortcut |
| --- | --- | --- |
| Herdr | Jump to workspace 1–9 | Hold `Ctrl+Option` and press the workspace number |
| Herdr | Find a workspace by name | `Ctrl+A w`, type to filter, then `Enter` |
| Herdr | Show or hide the left sidebar with agents from every workspace | `Ctrl+A b` |
| Herdr | Focus the next or previous agent across workspaces | `Ctrl+Option+N` (next), `Ctrl+Option+P` (previous) |
| Herdr | Find an agent by name | `Ctrl+A a`, type to filter, then `Enter` |
| Herdr | Rename the focused pane | `Ctrl+A Shift+P`, type a name, then `Enter` |
| Herdr | Rename the current workspace | `Ctrl+A Shift+W`, type a name, then `Enter` |
| Herdr | Rename the agent in the focused pane | `Ctrl+A Shift+A`, type a name, then `Enter` |
| Herdr | Toggle between the two most recently focused panes, including across workspaces | `Ctrl+A p` |
| Herdr | Find a pane | `Ctrl+A g` |
| Herdr | Open Codex above a shell in the current directory | `Ctrl+A c` or `Ctrl+Alt+C` |
| Herdr | Open Claude Code above a shell in the current directory | `Ctrl+A Shift+C` or `Ctrl+Alt+Shift+C` |
| Herdr finder | Move through matches, jump, or cancel | `Ctrl+J` (down), `Ctrl+K` (up), `Enter` (jump), `Esc` (cancel) |
| Herdr or tmux | Split the current pane | `Ctrl+A \` (side by side), `Ctrl+A -` (stacked) |
| Herdr | Focus an adjacent pane | `Ctrl+A h` (left), `Ctrl+A j` (down), `Ctrl+A k` (up), `Ctrl+A l` (right) |
| Herdr | Switch tabs | `Ctrl+Alt+[` (previous), `Ctrl+Alt+]` (next) |
| Herdr | Zoom the pane or toggle the sidebar | `Ctrl+Alt+Z` (zoom), `Ctrl+A b` (sidebar) |
| Herdr | Open a popup | `Ctrl+A Alt+G` (Lazygit), `Ctrl+A Alt+T` (htop), `Ctrl+A Alt+S` (shell) |
| tmux | Open a window in the current pane’s directory | `Ctrl+A c` |
| tmux, vi copy mode | Select and copy text | `v` to begin selecting, `y` to copy. After leaving copy mode, `Ctrl+A Shift+P` pastes. |
| Neovim, normal mode | Toggle or focus Claude Code | `Space a c` (toggle), `Space a f` (focus) |
| Neovim, visual mode | Send the selection to Claude Code | `Space a s` |
| Neovim, normal mode | Accept or reject a Claude diff | `Space a a` (accept), `Space a d` (reject) |
| Neovim, normal mode | Show diagnostics | `Space x d` (current buffer), `Space x w` (workspace) |
| Neovim, insert mode | Return to normal mode | `k j` |
| Emacs | Search lines in the current buffer or search the project with ripgrep | `Ctrl+S` (buffer), `Ctrl+C p s` (project) |
| Emacs | Switch buffers or open a recent file | `Ctrl+X b` (buffers), `Ctrl+X Ctrl+R` (recent files) |
| Emacs, Evil normal mode | Switch projects or open a terminal | `Space p w` (projects), `Space p v` (vterm) |
| Zsh prompt | Recall history entries containing the text you’ve typed | `↑` or `Ctrl+J` (older), `↓` or `Ctrl+K` (newer) |
| Zsh prompt | Move forward one word | `Ctrl+F` |
| Git (shell) | Show working tree status | `gs` |
| Lazygit (shell) | Open the Git UI | `lg` |
| Neovim (shell) | Edit a file | `v <file>` |
| ripgrep and fzf (shell) | Preview matching lines and open the selected match in your editor | `sp <pattern>` |
| Docker Compose (shell) | List containers in the current Compose project | `dc ps` |
| Kubernetes (shell) | List pods, services, or nodes, respectively | `kgpo`, `kgs`, `kgn` |

## Herdr setup

On a configured Mac with Nix and Homebrew, run `git pull` and `make switch`
from the repository root. The switch installs Herdr and Codex, applies the
keybindings and helpers from `config/herdr/`, and enables the worktree plugin.
The default Herdr session reloads its configuration if it is running.

Creating or opening a worktree in Herdr starts Codex above a terminal in the
checkout root. The tab and Codex pane show the Git branch name (or the short
commit ID for a detached HEAD). Opening the same workspace again preserves its layout.
When finished, choose **Delete worktree checkout…** on the worktree's sidebar row
to close its panes and remove the checkout. Git keeps the branch.

The left sidebar lists agents from every workspace in priority order. Each row includes the workspace name. Use `Ctrl+Option+N` and `Ctrl+Option+P` to move through the list.

Agent names must start with a lowercase letter and contain 1–32 characters.
Use lowercase letters, digits, hyphens, or underscores, as in `code-review`.
