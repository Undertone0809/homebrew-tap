# Undertone0809 Homebrew Tap

Official Homebrew tap for [Cublet](https://cublet.cc/) — an open-source macOS disk space analyzer, temporal scan-diff viewer, and local MCP cleaner.

## Install Desktop App + MCP

```bash
brew install --cask undertone0809/tap/cublet
```

## Install Standalone MCP Kernel Only (Headless, No Desktop App)

```bash
brew install undertone0809/tap/cublet-mcp
cublet-cleaner --doctor
cublet-cleaner --install-skill
cublet-cleaner --print-config codex --allow-cleanup
```

The standalone `cublet-mcp` formula installs the signed, notarized pure-Rust `cublet-cleaner` binary (~3 MB compressed) with all 16 Full MCP tools (including disk scan, growth diff, guarded build-cache recovery, and reviewed app uninstall) plus the bundled `cublet` Agent Skill — zero Electron or Desktop App required.

## Upgrade

```bash
# Desktop App
brew upgrade --cask undertone0809/tap/cublet

# Standalone MCP Kernel
brew upgrade undertone0809/tap/cublet-mcp
```

## Uninstall

```bash
brew uninstall --cask undertone0809/tap/cublet
# or standalone MCP kernel:
brew uninstall undertone0809/tap/cublet-mcp
```

To also remove local desktop app data, caches, and preferences:

```bash
brew uninstall --cask --zap undertone0809/tap/cublet
```

## Requirements & Verification

- macOS 13 (Ventura) or later
- Signed and notarized Apple Silicon (`arm64`) and Intel (`x64`) artifacts verified against SHA-256 digests from [`cublet.cc/releases/latest.json`](https://cublet.cc/releases/latest.json)
- Source code: [Undertone0809/Cublet](https://github.com/Undertone0809/Cublet) (MIT License)
