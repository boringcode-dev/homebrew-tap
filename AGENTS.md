# AGENTS.md

## Canonical shared instructions

This is the single canonical AI-agent guide for this repository.

- Do not add tool-specific instruction files such as `CLAUDE.md`, `CODEX.md`,
  `HERMES.md`, Copilot instructions, or Cursor rule files unless there is a hard
  technical requirement that `AGENTS.md` cannot satisfy.
- If an agent or editor supports repository instructions, point it at `AGENTS.md`
  rather than maintaining a parallel policy file.
- When updating agent guidance, update this file only.

## Project overview

Homebrew tap for [`signal.` desktop](https://github.com/boringcode-dev/boring-signal-desktop).
The cask installs the Tauri menu-bar app as `/Applications/boring-signal.app`.

## Repository layout

- `Casks/boring-signal-desktop.rb` — the desktop app cask.
- `.github/workflows/bump-cask.yml` — updates the cask from desktop releases.
- `README.md` — install, upgrade, uninstall, and maintainer instructions.
- `SECURITY.md` — reporting and scope.

## Naming

- Desktop cask token: `boring-signal-desktop`.
- Desktop app bundle: `boring-signal.app`.
- Reserve `boring-signal` for the future CLI formula; do not use it for the cask.
- Keep the app bundle identifier `dev.boringcode.signal-desktop` for uninstall and
  data cleanup.

## Cask rules

- Pin `version` and the DMG `sha256` to the published desktop release.
- URL:

  ```text
  https://github.com/boringcode-dev/boring-signal-desktop/releases/download/v#{version}/boring-signal_#{version}_aarch64.dmg
  ```

- Keep `depends_on arch: :arm64` and `depends_on macos: :sonoma`.
- Install with `app "boring-signal.app"`; do not use a cask target rename.
- Preserve `uninstall quit: "dev.boringcode.signal-desktop"` and the WebKit/cache
  `zap` paths.
- Keep the unnotarized caveat. Do not add a postflight or arbitrary command that
  strips Gatekeeper quarantine; signing/notarization is the proper fix.
- Verify changes with:

  ```bash
  brew style Casks/boring-signal-desktop.rb
  brew audit --cask --strict --online boringcode-dev/tap/boring-signal-desktop
  brew install --cask --dry-run boringcode-dev/tap/boring-signal-desktop
  ```

  Homebrew 7 requires an explicit `brew trust` for third-party taps. When
  validating locally, tap/trust, run the checks, then untrust/untap.

## Update workflow

- The desktop release workflow dispatches `boring-signal-release` to this
  repository after publishing; do not reintroduce a cron schedule.
- The workflow validates the release version as `x.y.z` and the asset name as
  `boring-signal_<version>_aarch64.dmg`, downloads the DMG, verifies its SHA-256,
  and commits the updated cask with this repository's `GITHUB_TOKEN`.
- Keep `permissions: contents: write` and manual `workflow_dispatch` support.
- The desktop repo owns the cross-repository `HOMEBREW_TAP_TOKEN` secret. Never
  add a token to this repository or its workflow.

## Security considerations

- Never commit tokens, credentials, or downloaded DMGs.
- Keep the release URL and checksum pinned; do not weaken validation.
- Report vulnerabilities according to `SECURITY.md`.
- Cask updates are supply-chain changes: review version, URL, and checksum.

## Commit / PR conventions

Conventional Commits (`feat:`, `fix:`, `chore:`, `docs:`, ...). Open a PR and
merge after the cask/workflow checks pass. The automation may commit cask bumps
directly to `main`.
