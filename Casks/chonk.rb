cask "chonk" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "08da5b844ad086f7f00a5a8593ae36eb7e2f5662d546a6d163fe3db5c9ce01dd",
         intel: "6e95297d249e0e13ea788d206fc89f3abc211deff792422d9985ef4403302cbe"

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
