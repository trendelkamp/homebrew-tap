# trendelkamp/homebrew-tap

Homebrew casks maintained by [trendelkamp](https://github.com/trendelkamp).

## DockAnchor

Keeps the macOS Dock on one display in multi-monitor setups. Maintained fork of the archived [bwya77/DockAnchor](https://github.com/bwya77/DockAnchor).

```bash
brew tap trendelkamp/tap
brew trust trendelkamp/tap
brew install --cask trendelkamp/tap/dockanchor
```

Homebrew only loads casks from third-party taps after you trust them (`brew trust`).

If you installed the original cask (`bwya77/tap/dockanchor`), remove it before installing:

```bash
brew uninstall --cask bwya77/tap/dockanchor
brew untap bwya77/tap
```
