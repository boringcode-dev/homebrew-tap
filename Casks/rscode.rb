cask "rscode" do
  version "1.151.0.5"
  sha256 "5ca6c4f791cfd3e8e1f9e1ed0463c2b95e01f5b8c295b16280d05745202a75eb"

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
