# Philosophy

## Small on purpose

I see dotfiles repos with thousands of lines and dozens of plugins. Mine has 18 files and maybe 500 total lines. Here's why.

## The cost of config

Every line of config:
- I have to remember why it's there
- Has to keep working as upstream tools change
- Has to make sense when I `git blame` it in 2 years

If I can't articulate why a line exists, it gets deleted.

## The 90-day rule

Twice a year I look at:
1. Aliases — anything I haven't used in 90 days gets deleted
2. Brewfile entries — anything I haven't run in 90 days gets removed
3. Plugins — anything I'd notice the absence of stays; everything else goes

## The fresh-machine test

If I get a new laptop, I want to be productive in < 30 min. Big dotfiles repos fail this test — there's always a tool that won't install on the new OS version, or a plugin that broke since I last updated.

My repo passes: `git clone + ./install.sh + done`.

## Tools I don't use here

- **Nix** — the reproducibility is real, the investment to learn it deeply was more than my fresh-machine setup cost ever was. Different tradeoff for different people.
- **chezmoi / yadm** — overhead for managing template differences across machines. I have one machine setup; symlinks are enough.
- **oh-my-zsh / prezto** — too much magic, slows down shell startup, hides too much from me.
