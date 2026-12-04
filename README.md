# tissanr/tap

Homebrew-Tap für meine Tools.

```bash
brew tap tissanr/tap
```

| Formel   | Beschreibung |
|----------|--------------|
| `mdview` | [MDView](https://github.com/tissanr/MumMD) – minimaler, nativer Markdown-Viewer für macOS mit Live-Reload |
| `kalkuel` (Cask + Formel) | [Kalkül](https://github.com/tissanr/kalkuel) – Markdown-Editor, der rechnet: App und Kommandozeilen-Tool |

```bash
brew install tissanr/tap/mdview
```

```bash
brew trust --tap tissanr/tap              # einmalig: Homebrew 7 lädt fremde Taps nur, wenn man ihnen vertraut
brew install --cask tissanr/tap/kalkuel   # Kalkül.app
brew install tissanr/tap/kalkuel          # `kalkuel` im Terminal (braucht Node)
```

Kalkül ist noch nicht mit einer Apple Developer ID signiert: macOS verweigert den ersten Start. Einmal unter Systemeinstellungen → Datenschutz & Sicherheit → „Dennoch öffnen“ freigeben. `Formula/kalkuel.rb` und `Casks/kalkuel.rb` schreibt der Release-Workflow von tissanr/kalkuel – nicht hier von Hand ändern.
