# Aliases cheatsheet

## Git (8 aliases)

| Alias | Expands to | Usage |
|---|---|---|
| `g` | `git` | Bare prefix |
| `gs` | `git status` | 50× a day |
| `gd` | `git diff` | 30× a day |
| `gco` | `git checkout` | 10× a day |
| `gp` | `git push` | 5-10× a day |
| `gl` | `git log --oneline -20` | When checking recent history |

## Git config aliases

| `git X` | Does |
|---|---|
| `git s` | Short status |
| `git lg` | Pretty log graph |
| `git amend` | Amend last commit without changing message |
| `git undo` | Undo last commit, keep changes staged |
| `git please-force` | `--force-with-lease` (safer than `--force`) |

## Why no z / fasd / autojump

Tried them all. Didn't stick. I navigate with `cd` + tab completion + tmux pane history. The mental overhead of learning a new directory-jumping language wasn't worth the seconds saved.

## Why no `alias rm='rm -i'`

Because I want `rm` to mean `rm`. The day I rely on a safety alias is the day I'm on a machine without it and lose work.
