#!/usr/bin/env bash
# Idempotent installer. Safe to run repeatedly.
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$HOME"

# Symlink top-level dotfiles.
for f in .zshrc .zsh_aliases .tmux.conf .vimrc .gitconfig; do
  src="$DOTFILES_DIR/$f"
  dst="$HOME/$f"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    continue
  fi
  if [ -e "$dst" ]; then
    mv "$dst" "$dst.bak.$(date +%s)"
    echo "backed up existing $dst"
  fi
  ln -s "$src" "$dst"
  echo "linked $f"
done

# Symlink XDG config files.
mkdir -p "$HOME/.config/git"
ln -sfn "$DOTFILES_DIR/.config/git/ignore" "$HOME/.config/git/ignore"

# Homebrew bundle.
if command -v brew >/dev/null 2>&1; then
  brew bundle --file="$DOTFILES_DIR/Brewfile" --no-lock
else
  echo "brew not installed; skipping Brewfile"
fi

# TPM (tmux plugin manager).
if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
  git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
fi

echo "done."
