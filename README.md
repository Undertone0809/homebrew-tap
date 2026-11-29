# Undertone0809 Homebrew Tap

Official Homebrew tap for [Cublet](https://cublet.cc/) — an open-source macOS disk space analyzer, temporal scan-diff viewer, and local MCP cleaner.

## Install Cublet

```bash
brew install --cask undertone0809/tap/cublet
```

Or tap first:

```bash
brew tap undertone0809/tap
brew install --cask cublet
```

## Upgrade

```bash
brew upgrade --cask undertone0809/tap/cublet
```

## Uninstall

```bash
brew uninstall --cask undertone0809/tap/cublet
```

To also remove local app data, caches, and preferences:

```bash
brew uninstall --cask --zap undertone0809/tap/cublet
```

## Requirements & Verification

- macOS 13 (Ventura) or later
- Signed and notarized Apple Silicon (`arm64`) and Intel (`x64`) installers verified against SHA-256 digests from [`cublet.cc/releases/latest.json`](https://cublet.cc/releases/latest.json)
- Source code: [Undertone0809/Cublet](https://github.com/Undertone0809/Cublet) (MIT License)
