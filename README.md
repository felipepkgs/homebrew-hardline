# Homebrew tap for Hardline

Install Hardline on Apple Silicon macOS 11 or later:

```sh
brew install --cask felipepkgs/hardline/hardline
```

Upgrade with `brew upgrade --cask felipepkgs/hardline/hardline`. Uninstalling keeps the queue and settings; `brew uninstall --cask --zap felipepkgs/hardline/hardline` also removes them. Downloaded files in `~/Downloads/Torrents` are kept.

Without Homebrew, download the app ZIP from the [latest release](https://github.com/felipepkgs/hardline/releases/latest), open it, and move `Hardline.app` into Applications. The app is ad-hoc signed and not notarized, so macOS may require Control-click → Open the first time.

The cask is updated by the Hardline release workflow. In the `felipepkgs/hardline` repository, add a fine-grained GitHub token as the Actions secret `HOMEBREW_TAP_TOKEN`. Grant it `Contents: read and write` access to `felipepkgs/homebrew-hardline`. Releases still publish without the token, but the tap will need a manual version and SHA-256 update until it is configured.

Project site and release notes: <https://felipepkgs.github.io/hardline/>.
