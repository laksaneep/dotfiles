#!/bin/bash
# Set up a new Mac from this repo. Safe to re-run: anything already in place is skipped.
# Usage: ./install.sh
# (Works with bash 3.2, the version that ships with macOS.)

set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
PACKAGES="zsh starship tmux wezterm nvim"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
WARNINGS=""

step() { printf '\n\033[1;34m==> %s\033[0m\n' "$1"; }
warn() {
  printf '\033[1;33m!! %s\033[0m\n' "$1"
  WARNINGS="$WARNINGS
  - $1"
}

if [ "$(uname -s)" != "Darwin" ]; then
  echo "This script only supports macOS." >&2
  exit 1
fi

# ---------------------------------------------------------------
step "1/6 Homebrew"
find_brew() {
  local b
  for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [ -x "$b" ]; then echo "$b"; return; fi
  done
}
BREW="$(find_brew)"
if [ -z "$BREW" ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  BREW="$(find_brew)"
fi
if [ -z "$BREW" ]; then
  echo "Homebrew installation failed." >&2
  exit 1
fi
eval "$("$BREW" shellenv)"
# Put brew on PATH in new terminals (.zshrc needs brew and starship)
if ! grep -qs 'brew shellenv' "$HOME/.zprofile"; then
  printf 'eval "$(%s shellenv)"\n' "$BREW" >>"$HOME/.zprofile"
fi

# ---------------------------------------------------------------
step "2/6 Brewfile packages (the first run takes a while)"
brew bundle --no-upgrade --file "$DOTFILES/Brewfile" ||
  warn "Some Brewfile items failed to install, see the output above"
if ! command -v stow >/dev/null; then
  echo "stow is missing, cannot continue. Try: brew install stow" >&2
  exit 1
fi

# ---------------------------------------------------------------
step "3/6 oh-my-zsh, TPM, nvm"
clone() { # clone <url> <destination>
  if [ -d "$2" ]; then
    echo "Already installed: $2"
  else
    git clone --depth 1 "$1" "$2" || warn "Failed to clone $1"
  fi
}
clone https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
clone https://github.com/nvm-sh/nvm.git "$HOME/.nvm"

# ---------------------------------------------------------------
step "4/6 Link configs with stow"
# Existing files in the way are moved to $BACKUP, never deleted
backup_conflict() { # backup_conflict <path relative to ~>
  local part path="" rest="$1"
  while [ -n "$rest" ]; do
    part="${rest%%/*}"
    path="${path:+$path/}$part"
    if [ "$part" = "$rest" ]; then rest=""; else rest="${rest#*/}"; fi
    # Stop at the first symlink, or at the file itself
    if [ -L "$HOME/$path" ] || { [ -z "$rest" ] && [ -e "$HOME/$path" ]; }; then
      mkdir -p "$BACKUP/$(dirname "$path")"
      mv "$HOME/$path" "$BACKUP/$path"
      echo "Backed up: ~/$path"
      return
    fi
  done
}

cd "$DOTFILES"
for pkg in $PACKAGES; do
  while IFS= read -r rel; do
    # Files stow never links
    case "$rel" in README* | .gitignore | */.gitignore | .DS_Store | */.DS_Store) continue ;; esac
    # Skip files that are already linked correctly
    if [ "$HOME/$rel" -ef "$pkg/$rel" ]; then continue; fi
    backup_conflict "$rel"
  done < <(cd "$pkg" && find . -type f | sed 's|^\./||')
  # --no-folding links file by file; otherwise all of ~/.config could become a link into this repo
  stow --no-folding --target="$HOME" --restow "$pkg"
  echo "Linked: $pkg"
done

# Remove broken links into this repo (left behind when a repo file is deleted or renamed)
if [ -d "$HOME/.config/nvim" ]; then
  find "$HOME/.config/nvim" -type l ! -exec test -e {} \; -print | while IFS= read -r link; do
    case "$(readlink "$link")" in
      *"$(basename "$DOTFILES")/nvim/"*) rm "$link" && echo "Removed broken link: $link" ;;
    esac
  done
fi

# ---------------------------------------------------------------
step "5/6 Node.js"
# nvm does not work with set -eu, so run it in a separate bash
if [ -s "$HOME/.nvm/nvm.sh" ]; then
  NVM_DIR="$HOME/.nvm" /bin/bash -c '
    . "$NVM_DIR/nvm.sh" --no-use
    if [ "$(nvm version default)" = "N/A" ]; then
      nvm install -b --lts && nvm alias default "lts/*"
    else
      echo "Already installed: $(nvm version default)"
    fi' || warn "Node.js installation failed. Try: nvm install --lts"
fi

# ---------------------------------------------------------------
step "6/6 tmux and nvim plugins"
if command -v tmux >/dev/null && [ -x "$HOME/.tmux/plugins/tpm/bin/install_plugins" ]; then
  # Use a separate tmux server so open sessions are not affected
  (
    unset TMUX
    TMUX_TMPDIR="$(mktemp -d)"
    export TMUX_TMPDIR
    tmux -f /dev/null new-session -d -s setup
    tmux set-environment -g TMUX_PLUGIN_MANAGER_PATH "$HOME/.tmux/plugins/"
    status=0
    "$HOME/.tmux/plugins/tpm/bin/install_plugins" || status=$?
    tmux kill-server
    exit "$status"
  ) || warn "Some tmux plugins failed to install. Open tmux and press Ctrl+b, then Shift+i"
fi
if command -v nvim >/dev/null; then
  # Install missing plugins and move all of them to the versions in lazy-lock.json
  nvim --headless "+Lazy! restore" +qa || warn "Some nvim plugins failed to install. Open nvim and run :Lazy restore"
  echo
fi

# ---------------------------------------------------------------
step "Done"
if [ -d "$BACKUP" ]; then echo "Your previous files were moved to $BACKUP"; fi
if [ -n "$WARNINGS" ]; then printf 'Needs attention:%s\n' "$WARNINGS"; fi
echo "Close this terminal and open WezTerm"
