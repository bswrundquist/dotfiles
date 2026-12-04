# Dotfiles

Apply the dotfiles from the repository root.

```bash
make switch
```

## Keyboard shortcuts

`+` means hold keys together. Spaces mean press keys in sequence. For example,
`Ctrl+A Shift+C` means press Ctrl+A, release, then press Shift+C. In the
Neovim and Emacs rows, `Space` means the space bar.

| Tool or mode | Action | Keys |
| --- | --- | --- |
| Herdr | Open Codex above a shell in the current directory | `Ctrl+A c` or `Ctrl+Alt+C` |
| Herdr | Open Claude Code above a shell in the current directory | `Ctrl+A Shift+C` or `Ctrl+Alt+Shift+C` |
| Herdr | Find an agent, pane, or workspace | `Ctrl+A a` (agent), `Ctrl+A g` (pane), `Ctrl+A w` (workspace) |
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

## Command shortcuts

Type these at the Zsh prompt and press Enter.

| Tool | Shortcut | Action |
| --- | --- | --- |
| Git | `gs` | Show working tree status. |
| Lazygit | `lg` | Open the Git UI. |
| Neovim | `v <file>` | Edit a file. |
| ripgrep and fzf | `sp <pattern>` | Preview matching lines and open the selected match in your editor. |
| Docker Compose | `dc ps` | List containers in the current Compose project. |
| Kubernetes | `kgpo`, `kgs`, `kgn` | List pods, services, or nodes, respectively. |

## Herdr setup

Edit keybindings and helpers in `config/herdr/`, then run `make switch`.

To restore the Space-Scoped Agents plugin on a new machine, run this once after installation.

```bash
herdr plugin install ShankyJS/herdr-space-scoped-agents --ref 71e8cd9c97ae2eb81808c49dc801045191891224
```
