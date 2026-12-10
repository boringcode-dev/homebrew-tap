cask "boring-signal-desktop" do
  version "0.4.4"
  sha256 "6d8b3ba835c6b1c78778bbd9ccfb0e0cfb147c254958042723bec8051d7092d2"

  url "https://github.com/boringcode-dev/boring-signal-desktop/releases/download/v#{version}/boring-signal_#{version}_aarch64.dmg"
  name "signal."
  desc "Menu-bar reader for engineering and research signals"
  homepage "https://signal.boringcode.dev/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "boring-signal.app"

  uninstall quit: "dev.boringcode.signal-desktop"

  zap trash: [
    "~/Library/Caches/dev.boringcode.signal-desktop",
    "~/Library/Caches/signal-desktop",
    "~/Library/WebKit/dev.boringcode.signal-desktop",
    "~/Library/WebKit/signal-desktop",
  ]

  caveats <<~EOS
    signal. is not notarized. If macOS blocks the first launch, approve it in
    System Settings → Privacy & Security, or run:
      xattr -dr com.apple.quarantine "/Applications/boring-signal.app"
  EOS
end
