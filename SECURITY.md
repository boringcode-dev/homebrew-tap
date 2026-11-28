# Security Policy

## Supported versions

Security fixes target the latest cask on `main` and the current desktop app
release. Older cask versions are not supported.

## Reporting a vulnerability

Please report suspected vulnerabilities by emailing
[hi@boringcode.dev](mailto:hi@boringcode.dev) instead of using the public issue
tracker. Include:

- the cask version and a link to the affected cask
- the release URL and checksum involved
- steps to reproduce the issue
- the potential impact or a proof of concept

We will acknowledge the report within 48 hours. Do not include live tokens or
credentials in a report.

## Scope

In scope:

- cask metadata: release URL, version, SHA-256, app target, uninstall, and zap paths
- integrity of the desktop DMG referenced by the cask
- the cask bump workflow: dispatch trigger, release/asset validation, and commit/push behavior
- the Homebrew tap's own GitHub Actions configuration

Out of scope:

- the desktop app runtime — report those to
  [boringcode-dev/boring-signal-desktop](https://github.com/boringcode-dev/boring-signal-desktop)
- the `signal.` web app, Cloudflare Worker, and D1 data
- Homebrew itself
- GitHub release hosting or availability
- the expected Gatekeeper warning for unsigned, unnotarized builds

## Security posture

- Every cask pins the DMG `sha256` to the published release artifact.
- The bump workflow validates the version format and exact asset name before
  downloading or writing the cask.
- No secrets are stored in this repository. The desktop repository holds the
  `HOMEBREW_TAP_TOKEN` Actions secret used only to dispatch the update.
- The tap workflow has only the permissions it needs to read the release and
  commit the cask update.
- The cask does not bypass Gatekeeper; the unnotarized caveat is documented for
  the user.

## Disclosure timeline

We aim to:

1. acknowledge receipt within 48 hours
2. reproduce and investigate the issue
3. develop and test a fix
4. update the tap and any affected release references
5. notify the reporter of the resolution

This is a small personal project, so timelines are best-effort. We appreciate
responsible disclosure and will credit reporters unless they prefer to remain
anonymous.
