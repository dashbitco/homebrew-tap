cask "chonk" do
  arch arm: "aarch64", intel: "x64"

  version "0.0.17"
  sha256 arm:   "a8747831558b08bafb20795e1c07ccf819f50366a6108ab9ab4dad8aab66a185",
         intel: "cc8427bcfc21e0144be43741128fd3cfc6079ac2d6bcef22bd0c05fa312a45d9"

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
