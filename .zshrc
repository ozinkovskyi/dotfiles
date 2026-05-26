# Minimal zsh config. No oh-my-zsh — too much magic, too slow.

# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE

# Prompt: simple, two-line. Shows cwd + git branch.
autoload -Uz vcs_info
zstyle ':vcs_info:git:*' formats ' (%b)'
precmd() { vcs_info }
setopt PROMPT_SUBST
PROMPT='%F{cyan}%~%f%F{magenta}${vcs_info_msg_0_}%f
$ '

# Tab completion
autoload -Uz compinit && compinit

# Aliases (sourced separately so they're easy to find/edit)
[ -f ~/.zsh_aliases ] && source ~/.zsh_aliases

# PATH additions
export PATH="$HOME/.local/bin:/opt/homebrew/bin:$PATH"

# Default editor
export EDITOR=vim
export VISUAL=vim

# fzf if installed
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
