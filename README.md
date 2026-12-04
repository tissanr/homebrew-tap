# tissanr/tap

Homebrew-Tap für meine Tools.

```bash
brew tap tissanr/tap
```

| Formel   | Beschreibung |
|----------|--------------|
| `mdview` | [MDView](https://github.com/tissanr/MumMD) – minimaler, nativer Markdown-Viewer für macOS mit Live-Reload |
| `kalkuel` (Cask + Formel) | [Kalkül](https://github.com/tissanr/kalkuel) – Markdown-Editor, der rechnet: App und Kommandozeilen-Tool |
| `tilingmac` | [TilingMac](https://github.com/tissanr/tiling-mac) – automatisches Tiling für macOS mit Hauptfenster, Fensterstapel und zehn Arbeitsflächen |

```bash
brew install tissanr/tap/mdview
```

```bash
brew install --cask tissanr/tap/kalkuel   # Kalkül.app
brew install tissanr/tap/kalkuel          # `kalkuel` im Terminal (braucht Node)
```

Kalkül ist noch nicht mit einer Apple Developer ID signiert: macOS verweigert den ersten Start. Einmal unter Systemeinstellungen → Datenschutz & Sicherheit → „Dennoch öffnen“ freigeben. `Formula/kalkuel.rb` und `Casks/kalkuel.rb` schreibt der Release-Workflow von tissanr/kalkuel – nicht hier von Hand ändern.

```bash
brew install tissanr/tap/tilingmac
tilingmac
```

TilingMac wird lokal aus dem Quellcode gebaut (braucht die Xcode Command Line Tools). Nach jedem Update die Freigabe für die Bedienungshilfen neu erteilen.
