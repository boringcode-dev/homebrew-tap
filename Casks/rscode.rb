cask "rscode" do
  version "1.151.0.4"
  sha256 "7f093ca55309f7a580dd183bdca15a8efb918dfe1631d8b0366bcb8299950ea3"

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
