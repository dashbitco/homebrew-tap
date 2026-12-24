cask "chonk" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.3"
  sha256 arm:   "5c3ba89ec185741b1796b1646a380fc13a0f8c130943a83c48e8e79375b48177",
         intel: "fa98b2aa67aa8ea1aabdf6c49efdae743e599fb6618a4053a8c5b3ef99050c04"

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
