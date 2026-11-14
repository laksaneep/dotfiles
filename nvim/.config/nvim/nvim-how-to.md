# NVIM 101 :

### nvim-tree - for beautiful window plane

- Toggle file explorer : `space + ee`

### blink.cmp - auto suggest completions 

- Show suggestion completion : `Ctrl + l` in **INSERT MODE**

### vim-tmux-navigator - tmux & split window

1. windows

- Split window in holizontally : `space + sh`
- Split window in vertically : `space + sv`
- Close current split window : `space + sx`
- Maximize / restore current split : `space + sm`

- Navigate to left window : `Ctrl-h`
- Navigate to right window : `Ctrl-l`
- Navigate to down window : `Ctrl-j`
- Navigate to up window : `Ctri-k`

2. tab

- Open new tab : `space + to`
- Close current tab: `space + tx`
- Go to next tab: `space + tn`
- Go to previos tab: `space + tp`

### telescope - for search file

- Find files in cwd : `space + ff`
  - `Ctrl-j` : go down
  - `Ctrl-k` : go up
  - `Ctrl-q` : send selected items to be quick fix list
- Find string in cwd : `space +fs

### which-key - for search keymap that config

- Searching for keymap : `space` and wait for 500 seconds

### auto-session - for save and restore session

- `space + ws` : save session
- `space + wr` : restore session

### todo-comment - for //TODO:, //BUG: , etc.

- `space + ft` : find //TODO: , //BUG, etc.

### LSP - code actions (works only in files that have a language server)

- `space + ca` : Open code actions
- `space + rn` : Rename variables
- `K` : See document
- `gd` : Go to definition
- `gR` : Show references
- `gi` : Go to implementation
- `space + d` : Show error/warning of current line
- `[d` / `]d` : Previous / next error
- `space + rs` : Restart LSP

### trouble - list errors and todos

- `space + xw` : All errors in workspace
- `space + xd` : Errors in current file
- `space + xt` : Todos

### oil - for open file explorer

- `-` : Open file explorer
- `space + -` : Open file explorer in floating popup
- `q` : Quit file explorer

### Others 

- `space + fp` : Copy file path to clipboard 
