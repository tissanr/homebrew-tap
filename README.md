# tissanr/tap

Homebrew tap for my tools.

```bash
brew tap tissanr/tap
```

| Name | Description |
|------|-------------|
| `mdview` | [MDView](https://github.com/tissanr/MumMD) – minimal native Markdown viewer for macOS with live reload |
| `kalkuel` (cask + formula) | [Kalkül](https://github.com/tissanr/kalkuel) – Markdown editor that calculates: app and command line tool |
| `tilingmac` | [TilingMac](https://github.com/tissanr/tiling-mac) – automatic tiling for macOS with a main window, a stack and ten workspaces |

```bash
brew install tissanr/tap/mdview
```

```bash
brew install --cask tissanr/tap/kalkuel   # Kalkül.app
brew install tissanr/tap/kalkuel          # `kalkuel` in the terminal (needs Node)
```

Kalkül is not signed with an Apple Developer ID yet, so macOS refuses the first launch. Allow it once under System Settings → Privacy & Security → "Open Anyway". `Formula/kalkuel.rb` and `Casks/kalkuel.rb` are written by the release workflow of tissanr/kalkuel – do not edit them here by hand.

```bash
brew install tissanr/tap/tilingmac
tilingmac
```

TilingMac is built from source on your Mac (needs the Xcode Command Line Tools). Grant Accessibility access again after every update.
