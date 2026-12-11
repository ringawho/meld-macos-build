# Meld macOS Patched Build

Builds upstream [Meld](https://gitlab.gnome.org/GNOME/meld) for macOS (Apple Silicon / `arm64`) on GitHub Actions with `MELD_3.24.1_MACOS_CI.patch` applied.

## What the patch includes

- **macOS appearance & icons**: WhiteSur light/dark GTK themes (automatically matched to macOS appearance), `Meld-WhiteSur-Icons`, `SF Pro` UI font, and headerbar integration.
- **Native input method switching**: Enables the Quartz GTK IM module (`GTK_IM_MODULE=quartz` + generated `immodules.cache`) and patches GTK 3.24.43 (`gtk-quartz-flagschanged.patch`) so modifier-key events (`NSEventTypeFlagsChanged`, e.g., Shift for Rime/Squirrel ASCII-mode switching) are forwarded to Cocoa's input context.

## Usage

1. Push this directory as a standalone GitHub repository.
2. In GitHub, open **Actions -> Build Meld macOS -> Run workflow** (or push a `v*` tag to also publish a GitHub Release).
3. Download the `Meld*.dmg` from the workflow artifacts (or the Release page).

> **Note:** The first run builds the GTK/Python dependency toolset from source via `dehesselle/meld_macos` and caches the resulting toolset `.dmg` in GitHub Actions cache. Subsequent runs reuse that cached toolset unless `dehesselle/meld_macos` or its build overlay changes.
