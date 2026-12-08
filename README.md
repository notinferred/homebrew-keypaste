# keypaste for Homebrew

[keypaste](https://keypaste.com/) keeps your passwords, API keys and project values in a KeePass file on your computer, and gives an AI agent a secret only when you allow it. This tap has the desktop app for macOS on Apple silicon, and the `keypaste` command alone for macOS and Linux.

## Install

```sh
brew install --cask notinferred/keypaste/keypaste   # the app
brew install notinferred/keypaste/keypaste          # the command alone
```

Install one. The app includes the `keypaste` command and offers to link it for your terminal.

## Update

The app updates itself. The command updates with `brew upgrade keypaste`.

## Remove

```sh
brew uninstall --cask keypaste          # the app
brew uninstall --zap --cask keypaste    # the app, and what keypaste added to this computer
brew uninstall keypaste                 # the command
```

`--zap` runs `keypaste uninstall`, which removes keypaste from each AI tool, browser fill, the terminal link and Open at login. Before removing the command alone, run `keypaste uninstall` for the same. Neither touches your vaults, their backups or `~/.keypaste`.

## How this tap is made

Each keypaste release writes these files from the files it publishes at `https://dl.keypaste.com` and their SHA-256 checksums, so a change made here by hand is replaced at the next release. Report a problem at [notinferred/keypaste](https://github.com/notinferred/keypaste/issues).
