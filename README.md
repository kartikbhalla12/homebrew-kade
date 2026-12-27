# Homebrew tap for Kade

[Kade](https://kade.kartikbhalla.dev) is a Claude-first code editor, built on Zed. This tap installs it on Macs with Apple Silicon and macOS 12 or later.

## Install

```
brew tap kartikbhalla12/kade
brew trust --cask kartikbhalla12/kade/kade
brew install --cask kade
```

macOS blocks Kade the first time, because it isn't signed with a paid Apple developer account. Go to **System Settings → Privacy & Security**, scroll down and click **Open Anyway**. You may have to do this again after an update.

If you already installed Kade from the DMG, move that copy to the Trash first. Your settings and chats stay.

## Update

```
brew update
brew upgrade --cask kade
```

## Remove

```
brew uninstall --cask kade
```
