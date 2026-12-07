cask "chonk" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "3dbfcba59128617ce8b05748ab8c553abd51bec40853af4b62e4729d5b27bbfa",
         intel: "1e1ffb7abfc8683c8aacbac45fe9f911119c42d1509a4d0e8cc55517fe19b602"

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
