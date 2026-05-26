#!/usr/bin/env bash
# Remove the symlinks. Does NOT remove Brewfile-installed packages.
set -euo pipefail

cd "$HOME"
for f in .zshrc .zsh_aliases .tmux.conf .vimrc .gitconfig; do
  if [ -L "$HOME/$f" ]; then
    rm "$HOME/$f"
    echo "removed $f"
  fi
done

if [ -L "$HOME/.config/git/ignore" ]; then
  rm "$HOME/.config/git/ignore"
fi

echo "done. brew packages left in place — uninstall them manually if you want."
