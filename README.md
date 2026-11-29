# CountZero Homebrew Tap

Official Homebrew Formulas & Casks for [count-zero.org](https://count-zero.org) tools.

## Neuromancer

Install Neuromancer (macOS & Linux) for Antigravity CLI and Claude Code:

```bash
brew install CountZero-ono/tap/neuromancer
```

Upgrade to the latest release:

```bash
brew upgrade neuromancer
```

## TagDeck

Install TagDeck on macOS (Apple Silicon & Intel, macOS 12+):

```bash
brew install --cask --no-quarantine CountZero-ono/tap/tagdeck
```

Upgrade to the latest release:

```bash
brew upgrade --cask --no-quarantine tagdeck
```

*(The `--no-quarantine` flag skips the first-open macOS Gatekeeper warning since TagDeck is free, MIT-licensed open source without a paid Apple notarization subscription. Checksums are verified automatically by Homebrew against the official GitHub Release.)*
