cask "rscode" do
  version "1.151.0.3"
  sha256 "330f4b5f87783bfe45c67f1d2613dea91facc72f18aa24d4611ddfffb3323184"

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
