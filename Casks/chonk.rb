cask "chonk" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.1"
  sha256 arm:   "ac998b43cc45661b2a001ee3e4ae4bb63a63d84d68150d298e11fabe96d998ac",
         intel: "7eba5a45075c9701f504e76b0a9f18364e0c4969eb88801c6ad1840641894b1e"

  url "https://github.com/dashbitco/chonk-releases/releases/download/v#{version}/Chonk-darwin-#{arch}.dmg"
  name "Chonk"
  desc "Locally synced, keyboard-first app for GitHub pull requests"
  homepage "https://chonk.gg/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Chonk.app"
  binary "#{appdir}/Chonk.app/Contents/MacOS/chonk-cli", target: "chonk"

  zap trash: [
    "~/Library/Application Support/Chonk",
    "~/Library/Caches/gg.chonk.Chonk",
    "~/Library/Logs/Chonk",
    "~/Library/Preferences/gg.chonk.Chonk.plist",
    "~/Library/WebKit/gg.chonk.Chonk",
  ]
end
