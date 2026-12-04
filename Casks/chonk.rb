cask "chonk" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "581864789ee2154a84e92ee2ccaff1aaa88978e24d189a6a8845fe2060996c3c",
         intel: "ddd35931890798cdbd638e21d82f5c0dbfd8625221658f7fcd50f4f0083e59d0"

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
