<p align="center"><img src="icon.png" width="256" alt="xcoke app icon"></p>

# homebrew-xcoke

Homebrew tap for **xcoke**, a macOS menu bar app and CLI that keeps your sideloaded iOS apps fresh on a free Apple Developer account.

## Install

```sh
brew install --cask gitkeniwo/xcoke/xcoke   # macOS app (Apple Silicon, macOS 15+)
brew install gitkeniwo/xcoke/xcoke          # xcoke command-line tool
```

> Or tap first:
> ```sh
> brew tap gitkeniwo/xcoke
> brew install --cask xcoke
> brew install xcoke
> ```

## First Launch (Gatekeeper)

xcoke is ad-hoc signed (not notarized with an Apple Developer ID). macOS will block the first open of each new version:

1. Open **xcoke** once and dismiss the warning.
2. Open **System Settings › Privacy & Security**.
3. Click **Open Anyway** next to the xcoke message, then confirm.

## Requirements

- macOS 15 (Sequoia) or later on Apple Silicon (`arm64`)
- Xcode with your Apple account signed in
- An iPhone or iPad paired with your Mac (USB or Wi-Fi)

## Releases

Binary archives (`xcoke-<version>.zip` and `xcoke-cli-<version>-arm64.tar.gz`) are attached to this repository's [GitHub Releases](https://github.com/gitkeniwo/homebrew-xcoke/releases).
