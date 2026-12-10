# muunleit-projects/homebrew-tap

A Homebrew tap (an additional package source for brew) for [TheTap](https://github.com/muunleit-projects/TheTap), a macOS menu bar app that reports outdated Homebrew packages and upgrades them in Terminal.

| Cask     | Description                                            |
| -------- | ------------------------------------------------------ |
| `thetap` | TheTap menu bar app (the app's interface is in German) |

## Requirements

- macOS 26 (Tahoe) or newer
- [Homebrew](https://brew.sh/)

## Install

```sh
brew tap muunleit-projects/tap
brew trust --cask muunleit-projects/tap/thetap
brew install --cask muunleit-projects/tap/thetap
```

Homebrew loads packages from third-party taps only after you have explicitly trusted them. `brew trust` does this for exactly this one cask.

## Approval in macOS

TheTap is signed ad hoc and not notarized, so macOS blocks it on first launch. To approve it, open the System Settings → **Datenschutz & Sicherheit** (_Privacy & Security_) and click **Dennoch öffnen** (_Open anyway_). All steps and dialogs are described in [First launch: approval in macOS](https://github.com/muunleit-projects/TheTap#first-launch-approval-in-macos).

## Update

TheTap lists its own new versions along with your other outdated packages; „Alles aktualisieren“ (_Upgrade all_) installs them. In Terminal:

```sh
brew update
brew upgrade --cask thetap
```

## Uninstall

```sh
brew uninstall --cask thetap
```

To remove the settings and the log file as well:

```sh
brew uninstall --zap --cask thetap
```

## License

[MIT](LICENSE) © 2026 muunleit-projects. This license covers the files in this tap; TheTap has its own [license](https://github.com/muunleit-projects/TheTap/blob/main/LICENSE).
