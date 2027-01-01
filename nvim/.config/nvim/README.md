# nvim

Go to a project folder and run `nvim`, or open one file with `nvim file.txt`.

## Basics

nvim has modes. You start in **normal** mode, where keys are commands. Press `i` to type text (**insert** mode), and `jk` quickly or `Esc` to go back to normal mode. If you get lost, press `Esc`.

| Keys (normal mode) | What it does |
| --- | --- |
| `:w` `Enter` | Save. Files with a formatter set up are also formatted |
| `:q` `Enter` | Close. `:q!` closes without saving |
| `u` / `Ctrl+r` | Undo / redo |
| `v`, then move | Select text |
| `y` / `d` | Copy / cut the selection. `yy` and `dd` do the whole line |
| `p` | Paste. nvim shares the Mac clipboard |
| `/word` `Enter` | Search in the file, `n` for the next match |

## Shortcuts

Most of my own shortcuts start with `Space`. Press `Space` and wait half a second to see a menu of them.

These work in normal mode unless it says otherwise.

### File tree

| Keys | What it does |
| --- | --- |
| `Space` `e` `e` | Show or hide the file tree |
| `Space` `e` `f` | Show the tree at the current file |
| `Space` `e` `c` | Collapse all folders |
| `Space` `e` `r` | Refresh the tree |

### Edit folders like text (oil)

| Keys | What it does |
| --- | --- |
| `-` | Open the folder of the current file |
| `Space` `-` | Same, in a floating window |
| `q` | Close it |

Change, add or delete lines to rename, create or delete files, then save with `:w`. Deleted files go to the Trash.

### Search

| Keys | What it does |
| --- | --- |
| `Space` `f` `f` | Find a file by name |
| `Space` `f` `s` | Find text in the whole project |
| `Space` `f` `c` | Find the word under the cursor in the whole project |
| `Space` `f` `r` | Open a recent file |
| `Space` `f` `t` | Find `TODO`, `BUG` and similar comments |
| `Space` `n` `h` | Clear the search highlight |

In the search window, `Ctrl+j` / `Ctrl+k` move down / up and `Enter` opens the file. `Tab` marks several results and `Ctrl+q` puts the marked ones in a list.

### Splits

| Keys | What it does |
| --- | --- |
| `Space` `s` `v` / `Space` `s` `h` | Split left and right / top and bottom |
| `Ctrl+h` / `j` / `k` / `l` | Move left / down / up / right, between splits and tmux panes |
| `Space` `s` `m` | Make the split full size, press again to go back |
| `Space` `s` `e` | Make all splits the same size |
| `Space` `s` `x` | Close the split |

### Tabs

| Keys | What it does |
| --- | --- |
| `Space` `t` `o` / `Space` `t` `x` | Open / close a tab |
| `Space` `t` `n` / `Space` `t` `p` | Next / previous tab |

### Code

| Keys | What it does |
| --- | --- |
| `K` | Show documentation for the word under the cursor |
| `gd` | Go to definition |
| `gR` | Show where it is used |
| `gi` | Go to implementation |
| `Space` `r` `n` | Rename everywhere |
| `Space` `c` `a` | Show quick fixes |
| `Space` `m` `p` | Format the file, or only the selection |
| `Space` `l` | Run the linter |
| `:lsp restart` `Enter` | Restart the language server if it gets stuck |

### Errors and todos

| Keys | What it does |
| --- | --- |
| `Space` `d` | Show the error on this line |
| `]d` / `[d` | Next / previous error |
| `Space` `x` `d` / `Space` `x` `w` | List errors in this file / the whole project |
| `Space` `x` `t` | List todos |
| `Space` `x` `q` / `Space` `x` `l` | Open the quickfix / location list |
| `]t` / `[t` | Next / previous todo comment |

### Edit faster

| Keys | What it does |
| --- | --- |
| `gcc` | Comment or uncomment the line. With text selected, use `gc` |
| `J` / `K` with text selected | Move the selected lines down / up |
| `ss` / `S` | Replace the line / the rest of the line with what you copied |
| `s`, then a motion | Replace that text with what you copied, for example `siw` for a word |
| `ysiw"` | Put `"` around the word |
| `cs"'` / `ds"` | Change `"` to `'` / remove the `"` around the cursor |
| `x` | Delete one character without copying it |
| `Space` `+` | Add 1 to the number under the cursor |
| `Ctrl+i` | Select the code under the cursor, press again to select more, `Backspace` for less |
| `Space` `f` `p` | Copy the path of this file |

### Git

| Keys | What it does |
| --- | --- |
| `Space` `l` `g` | Open lazygit, `q` to quit |
| `]h` / `[h` | Next / previous change in the file |
| `Space` `h` `p` | Preview the change |
| `Space` `h` `s` / `Space` `h` `r` | Stage / discard the change |
| `Space` `h` `S` / `Space` `h` `R` | Stage / discard all changes in the file |
| `Space` `h` `u` | Undo the last stage |
| `Space` `h` `b` | Show who changed this line |
| `Space` `h` `B` | Show that on every line you move to, press again to turn off |
| `Space` `h` `d` / `Space` `h` `D` | Compare the file with the staged version / the commit before the last one |

### Sessions

| Keys | What it does |
| --- | --- |
| `Space` `w` `s` | Save the open files and splits for this folder |
| `Space` `w` `r` | Restore them |

They are also saved when you quit, and restored when you run `nvim` in the same folder. This is off in `~`, `~/Dev`, `~/Downloads`, `~/Documents` and `~/Desktop` themselves.

## Suggestions while typing

Suggestions pop up on their own. Choose with `Ctrl+n` / `Ctrl+p` and accept with `Enter`. `Ctrl+l` opens the list again.

## Language servers

`K`, `gd`, `gR`, `gi`, `Space` `d`, rename and quick fixes need a language server. Lua, JavaScript and TypeScript are installed automatically; add others with `:Mason`.
