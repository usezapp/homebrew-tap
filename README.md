# Zapp Desktop

Downloads and the Homebrew tap for Zapp Desktop.

## Install

macOS (Homebrew):

```sh
brew tap usezapp/tap
brew trust usezapp/tap
brew install --cask usezapp/tap/zapp
```

Or download the installer from [Releases](https://github.com/usezapp/homebrew-tap/releases/latest):

- macOS Apple silicon: `Zapp_<version>_aarch64.dmg`
- macOS Intel: `Zapp_<version>_x64.dmg`
- Windows: `Zapp_<version>_x64-setup.exe`

The apps are not code-signed yet, so macOS and Windows warn on first launch.

## Releases

Releases are published here by the Zapp Desktop release pipeline, which also updates `Casks/zapp.rb` for stable versions.
Do not edit the cask by hand.
