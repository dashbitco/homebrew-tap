cask "chonk" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.0"
  sha256 arm:   "03f9c4ea7e27bd10fe209d8da40c593c64a5cb3c033893b03dd3d139443c209b",
         intel: "9af9200b11f1e89633f10a52d56f8f8e795b837ba15b699ca7ec5202b85bdc35"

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
