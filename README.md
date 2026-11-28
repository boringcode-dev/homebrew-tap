# boringcode-dev homebrew-tap

Homebrew cask for [signal. desktop](https://signal.boringcode.dev/), a tiny
menu-bar reader for engineering and research signals.

## Install

Homebrew 7 requires third-party taps to be trusted explicitly before their
casks can be loaded:

```bash
brew tap boringcode-dev/tap
brew trust boringcode-dev/tap
brew install --cask boringcode-dev/tap/boring-signal-desktop
```

Requires macOS 14 (Sonoma) or newer on Apple Silicon. The app is installed as
`/Applications/boring-signal.app`. If an older direct DMG installed
`/Applications/signal.app`, remove it first:

```bash
rm -rf /Applications/signal.app
```

## Upgrade

```bash
brew upgrade --cask boring-signal-desktop
```

## Uninstall

```bash
brew uninstall --cask boring-signal-desktop
```

Remove the app's local web data as well:

```bash
brew uninstall --zap --cask boring-signal-desktop
```

## Gatekeeper

The app is not notarized. If macOS blocks the first launch, approve it in
System Settings → Privacy & Security, or run:

```bash
xattr -dr com.apple.quarantine "/Applications/boring-signal.app"
```

## Maintainers

The cask pins the arm64 DMG from the
[signal. desktop releases](https://github.com/boringcode-dev/boring-signal-desktop/releases).

When a desktop release is published, the desktop release workflow dispatches a
`boring-signal-release` event to this repository. The **Bump cask** workflow
then reads the latest release, downloads the DMG, updates `version` and
`sha256`, and commits the cask with this repository's `GITHUB_TOKEN`. The
workflow can also be started manually from Actions → **Bump cask** → **Run
workflow**.

The desktop repository must have a repository secret named
`HOMEBREW_TAP_TOKEN`: a fine-grained personal access token scoped to this
repository with **Contents: Read and write**. If the workflow cannot push,
set Settings → Actions → General → Workflow permissions to
**Read and write permissions**.

## License

MIT — see [LICENSE](LICENSE).
