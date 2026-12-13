cask "rscode" do
  version "1.150.0.1"
  sha256 "8239391aaea77ecfb0cc253ccd0550dd01cda748597ade7a27f38e7aa01b618b"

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
