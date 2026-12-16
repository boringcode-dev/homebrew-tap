cask "rscode" do
  version "1.151.0.1"
  sha256 "0798c3893e60a6874e09adb0feed65b506fa84f4466dbf55c7fba49f950821ce"

  url "https://github.com/rokartur/rscode/releases/download/v#{version}/RSCode-#{version}-darwin-arm64.zip"
  name "RSCode"
  desc "Visual Studio Code rebuilt in Rust"
  homepage "https://rscode.app/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "RSCode.app"

  uninstall quit: "com.rokartur.rscode"

  zap trash: [
    "~/.rscode",
    "~/.vsrustium",
    "~/Library/Caches/com.rokartur.rscode",
    "~/Library/Caches/com.rokartur.rscode.ShipIt",
    "~/Library/Saved Application State/com.rokartur.rscode.savedState",
    "~/Library/WebKit/com.rokartur.rscode",
  ]
end
