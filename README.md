# homebrew-tap

Homebrew casks for macOS apps by [@scx13](https://github.com/scx13).

## Keybindr

Install:

```bash
brew tap scx13/tap
brew trust scx13/tap   # required on Homebrew 7+ for third-party taps
brew install --cask scx13/tap/keybindr
```

Upgrade:

```bash
brew upgrade --cask keybindr
```

While Keybindr is unsigned, macOS may require you to toggle it off and on again in
*System Settings → Privacy & Security → Accessibility* after an upgrade.
