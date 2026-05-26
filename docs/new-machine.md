# Setting up a new machine

## macOS

```bash
xcode-select --install
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
git clone https://github.com/ozinkovskyi/dotfiles.git ~/dotfiles
cd ~/dotfiles && ./install.sh
```

## What's NOT automated

- GitHub SSH key — different per machine, I do it manually
- 1Password app + login — manual
- App Store apps — manual
- Mackup / Migration Assistant for app prefs — I deliberately don't sync these

## Linux

Install.sh works there too, but you need to either install Homebrew on Linux or `apt install` the Brewfile equivalents. Skip the cask entries.

## Time budget

Goal: 30 minutes from "new laptop unboxed" to "I can do real work". Common slowdowns: brew downloading (~5-10 min, network-bound), Apple ID / iCloud sign-in delays.
