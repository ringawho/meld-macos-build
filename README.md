# Meld macOS Patched Build

Builds upstream [Meld](https://gitlab.gnome.org/GNOME/meld) for macOS (Apple Silicon / `arm64`) on GitHub Actions with `MELD_3.24.1_MACOS_CI.patch` applied.

## What the patch includes

- **macOS appearance & icons**: WhiteSur light/dark GTK themes (automatically matched to macOS appearance), `Meld-WhiteSur-Icons`, `SF Pro` UI font, and headerbar integration.
- **Native input method switching**: Enables the Quartz GTK IM module (`GTK_IM_MODULE=quartz` + generated `immodules.cache`) and patches GTK 3.24.43 (`gtk-quartz-flagschanged.patch`) so modifier-key events (`NSEventTypeFlagsChanged`, e.g., Shift for Rime/Squirrel ASCII-mode switching) are forwarded to Cocoa's input context.

## Install with Homebrew

```bash
brew tap ringawho/meld
brew install --cask ringawho/meld/meld-macos
```

The cask installs the Apple Silicon (`arm64`) app directly from this repository's GitHub Releases. It requires macOS 15 Sequoia or later. To upgrade later:

```bash
brew update
brew upgrade --cask meld-macos
```

To uninstall:

```bash
brew uninstall --cask meld-macos
```

> **Unsigned build:** macOS may still require `xattr -r -d com.apple.quarantine /Applications/Meld.app` before the first launch. Homebrew installation does not replace Developer ID signing and Apple notarization.

## Build with GitHub Actions

1. Open **Actions -> Build Meld macOS -> Run workflow** for a manual build, or push a `v*` tag to also publish a GitHub Release.
2. Download the `Meld*.dmg` from the workflow artifacts (ZIP-wrapped) or the Release page (raw DMG).
3. A tag build also updates `Casks/meld-macos.rb` on `main` with the new DMG version and SHA-256.

> **Note:** The first run builds the GTK/Python dependency toolset from source via `dehesselle/meld_macos` and caches the resulting toolset `.dmg` in GitHub Actions cache. Subsequent runs reuse that cached toolset unless `dehesselle/meld_macos` or its build overlay changes.
