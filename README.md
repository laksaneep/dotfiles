# dotfiles

My Mac configs in one place. Set up a new machine with a single script.

## Set up a new Mac

Open Terminal and run these one line at a time.

```sh
xcode-select --install
```

Wait for the installer window to finish (this gives you `git`), then run:

```sh
git clone https://github.com/laksaneep/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

Homebrew will ask for your Mac password along the way. If the script stops or something fails, it is safe to run `./install.sh` again.

### What the script does

1. Installs Homebrew
2. Installs every tool, app and font in the [Brewfile](Brewfile) ([full list](#programs-installed))
3. Installs oh-my-zsh, TPM (the tmux plugin manager) and nvm
4. Links the configs into place with stow. Existing files in the way are moved to `~/.dotfiles-backup/`, not deleted
5. Installs the LTS version of Node.js if nvm has no default version yet
6. Installs the tmux and nvim plugins. nvim plugins are set to the versions saved in `lazy-lock.json`, so every Mac gets the same ones

## Programs installed

Programs that `install.sh` downloads onto your Mac. Most come from the [Brewfile](Brewfile); oh-my-zsh, TPM, nvm, Node.js and the plugins are installed by the script itself.

| Type | Included |
| --- | --- |
| Apps | WezTerm, Raycast, Vorssaint |
| Fonts | Monaspace, Monaspice Nerd Font (Monaspace with icons), Fira Code |
| Shell | oh-my-zsh, Starship, zsh-syntax-highlighting, IRIS (autocomplete), bash |
| Terminal and editor | tmux + TPM, Neovim, and their plugins |
| Search and files | fzf, ripgrep, fd, bat, eza, tree, zoxide |
| Git | git, lazygit, gh (GitHub), glab (GitLab), GnuPG, pinentry-mac |
| Languages | Node.js LTS (through nvm), pyenv, pipx |
| Formatters and linters | prettier, eslint_d, stylua, black, isort, pylint |
| Setup | Homebrew, stow |

**Optional apps**, listed in the [Brewfile](Brewfile) but turned off: 1Password, Docker Desktop, Google Chrome, Obsidian, Rectangle, Visual Studio Code, Zed. Remove the leading `#` to install them.

## Config files

My own settings for those programs, stored in this repo. Nothing here is downloaded: `install.sh` only links each file to the place its program looks for it.

| Folder | For | Linked to |
| --- | --- | --- |
| `zsh/` | Zsh + oh-my-zsh | `~/.zshrc` |
| `starship/` | Prompt | `~/.config/starship.toml` |
| `tmux/` | tmux ([guide](tmux/README.md)) | `~/.tmux.conf` |
| `wezterm/` | WezTerm | `~/.wezterm.lua` |
| `nvim/` | Neovim ([shortcuts](nvim/.config/nvim/nvim-how-to.md)) | `~/.config/nvim/` |

## Everyday use

The config files in `~` are just links into this repo, so editing either one changes the same file.

### Get the latest configs on another Mac

```sh
cd ~/dotfiles
git pull
./install.sh
```

### Add a program

Add a line to the `Brewfile`, such as `brew "htop"` or `cask "obsidian"`

#### Install programs from the Brewfile

```sh
brew bundle --file ~/dotfiles/Brewfile
```

### Add a new config file

For example, a program called xxxx keeps its config in `~/.xxxx`:

```sh
cd ~/dotfiles
mkdir xxxx
mv ~/.xxxx xxxx/
stow xxxx
```

- `mkdir` creates a folder for the program. Any name works
- `mv` moves the real file into dotfiles
- `stow xxxx` creates a link at `~/.xxxx` that points to `~/dotfiles/xxxx/.xxxx`. Give stow the folder name, not the path to the file

Then:

1. Add `xxxx` to the `PACKAGES` line in [install.sh](install.sh). Without this, a new Mac will not link the file
2. Check that the file has no tokens or passwords before you push. This repo is public

#### Save a config change to GitHub

```sh
cd ~/dotfiles
git add -A
git commit -m "Describe what changed"
git push
```

## License

[MIT](LICENSE) © Laksanee P.
