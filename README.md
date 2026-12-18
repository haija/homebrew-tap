# haija/homebrew-tap

Official Homebrew tap for [Slipstream](https://haija.github.io/Slipstream/) — smart zero-resize Dock auto-hide (intellihide) and smooth desktop switching for macOS 27 (Apple Silicon, SIP enabled).

## Install

```sh
brew install --cask haija/tap/slipstream
```

Or tap first:

```sh
brew tap haija/tap
brew install --cask slipstream
```

## First Launch & Permissions

Slipstream is a free open-source build that is ad-hoc signed and not notarized. On first launch, either use **System Settings → Privacy & Security → Open Anyway** or clear only the quarantine attribute recursively:

```sh
xattr -dr com.apple.quarantine /Applications/Slipstream.app
```

Then enable **Slipstream** in **System Settings → Privacy & Security → Accessibility**.

## Uninstall

```sh
brew uninstall --cask slipstream
# Or remove logs & preferences too:
brew uninstall --cask --zap slipstream
```
