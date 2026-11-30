cask "chonk" do
  arch arm: "aarch64", intel: "x64"

  version "0.0.15"
  sha256 arm:   "f1b65c7df025c7af3325aac8ea9545dbb21aa32abc421dbebdd0634340804bb4",
         intel: "decc4f182d3b6cee710ff43e03eeb03afc7acca6e2d98503d2703dca6f24c5b4"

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
