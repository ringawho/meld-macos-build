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

## Build and release automation

- **Follow upstream:** Once per day, the workflow finds the newest numeric `X.Y.Z` tag in upstream Meld. If this repository does not have `vX.Y.Z`, it builds that version with the current patch from `main`. A successful build creates the tag and Release, uploads the raw DMG, and updates the Homebrew cask. A failed build publishes nothing and is retried by a later scheduled run.
- **Build a custom patch revision:** Push a tag such as `v3.24.1-1` or `v3.24.2-1`. The workflow builds the base version from the tag (`3.24.1` or `3.24.2`), uses the complete tag for the Release, and updates the cask.
- **Build without publishing:** Open **Actions -> Build Meld macOS -> Run workflow**. Manual dispatch only uploads a ZIP-wrapped workflow artifact; it does not create a Release or update the cask.

> **Note:** The first run builds the GTK/Python dependency toolset from source via `dehesselle/meld_macos` and caches the resulting toolset `.dmg` in GitHub Actions cache. Subsequent runs reuse that cached toolset unless `dehesselle/meld_macos` or its build overlay changes.
