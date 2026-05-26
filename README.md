# dotfiles

My dotfiles. Small on purpose — see [philosophy](./docs/philosophy.md).

## Install

```bash
git clone https://github.com/ozinkovskyi/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

The install script:
1. Symlinks the dotfiles into `$HOME`
2. Installs the listed Homebrew packages
3. Sets up tmux plugin manager (TPM)

It's idempotent — re-running it is safe.

## What's in here

| File | What |
|---|---|
| `.zshrc` | Shell config |
| `.zsh_aliases` | Aliases I use weekly |
| `.tmux.conf` | Tmux keybindings + statusline |
| `.vimrc` | Vim config (using Vim, not Neovim — I tried both, neither was clearly better for me) |
| `.gitconfig` | Git aliases + signing config |
| `.config/git/ignore` | Global gitignore |
| `Brewfile` | Homebrew bundle |
| `install.sh` | Idempotent installer |
| `uninstall.sh` | Removes symlinks |

## Docs

- [Philosophy](./docs/philosophy.md) — why this is small
- [Adding a new machine](./docs/new-machine.md)
- [The aliases I use most](./docs/aliases-cheatsheet.md)
