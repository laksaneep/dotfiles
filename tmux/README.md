# tmux

<img width="1425" height="954" alt="CleanShot 2568-08-16 at 4  53 35" src="https://github.com/user-attachments/assets/8061fbc7-36f8-4857-ab61-ef6ede52a529" />

tmux keeps your terminal work running in the background, even after you close the window. A **session** is one project, a **window** is like a tab, and a **pane** is a split inside a window.

The config file is [`.tmux.conf`](.tmux.conf), linked to `~/.tmux.conf`.

## Start and come back

Run these in the terminal:

| Command | What it does |
| --- | --- |
| `tmux new -s work` | Start a session called `work` |
| `tmux ls` | List running sessions |
| `tmux attach -t work` | Go back to `work` |

## Shortcuts

Inside tmux, most shortcuts take two steps: press `Ctrl+b` and let go, then press the next key. `Ctrl+b` tells tmux that the next key is for it, not for the program you are in. Other guides call this key the **prefix**.

| Keys | What it does |
| --- | --- |
| **Panes** | |
| `Ctrl+b` `\|` | Split left and right |
| `Ctrl+b` `-` | Split top and bottom |
| `Ctrl+h` / `j` / `k` / `l` | Move left / down / up / right (no `Ctrl+b` first, also works between nvim splits) |
| `Ctrl+b` `h` / `j` / `k` / `l` | Resize the pane |
| `Ctrl+b` `m` | Make the pane full size, press again to go back |
| `Ctrl+b` `x` | Close the pane |
| **Windows** | |
| `Ctrl+b` `c` | New window |
| `Ctrl+b` `1` to `9` | Go to that window |
| `Ctrl+b` `n` / `Ctrl+b` `b` | Next window / last used window |
| `Ctrl+b` `,` | Rename the window |
| **Sessions** | |
| `Ctrl+b` `o` | Find and switch sessions. Type a new name and press `Enter` to create one |
| `Ctrl+b` `d` | Leave tmux, everything keeps running |
| `Ctrl+b` `Ctrl+s` / `Ctrl+b` `Ctrl+r` | Save / restore all sessions, for example after a restart |
| **Other** | |
| `Ctrl+b` `p` | Open a floating terminal, press again to hide it |
| `Ctrl+b` `u` | Pick a link on the screen and open it |
| `Ctrl+b` `r` | Reload `~/.tmux.conf` after editing it |

## Scroll and copy

Scroll up with the mouse or trackpad, or press `Ctrl+b` `v`. This is **copy mode**: typing and pasting do not work until you press `q` to leave it.

To copy, drag with the mouse, or press `v` to start selecting, move, then press `y`. Both copy to the Mac clipboard and leave copy mode.

## Plugins

`install.sh` installs TPM (the tmux plugin manager) and all plugins for you. They live in `~/.tmux/plugins/`.

To add one, put a `set -g @plugin '...'` line next to the others in `.tmux.conf`, press `Ctrl+b` `r` to reload, then `Ctrl+b` `I` (capital i) to install it. `Ctrl+b` `U` updates plugins.

If TPM itself is missing, run this, then press `Ctrl+b` `I` inside tmux:

```sh
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```
