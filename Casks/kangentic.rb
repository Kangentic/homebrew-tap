cask "kangentic" do
  arch arm: "arm64", intel: "x64"

  version "0.75.0"
  sha256 arm:   "92494deb1f68bc83876b6565d07195d761e1962b1f727dc6ec873afcd83be333",
         intel: "ff5a23f7cca6e5f45da50d92c4a4e934813c0ee4a3c0628f4a70cd3c7d186541"

  url "https://github.com/Kangentic/kangentic/releases/download/v#{version}/Kangentic-#{version}-#{arch}.dmg"
  name "Kangentic"
  desc "Kanban board for running AI coding agents"
  homepage "https://www.kangentic.com/"

  auto_updates true
  depends_on macos: :ventura

  app "Kangentic.app"

  uninstall quit: "com.kangentic.app"

  zap trash: [
    "~/Library/Application Support/kangentic",
    "~/Library/Caches/com.kangentic.app",
    "~/Library/Caches/com.kangentic.app.ShipIt",
    "~/Library/Caches/kangentic-updater",
    "~/Library/Preferences/com.kangentic.app.plist",
    "~/Library/Saved Application State/com.kangentic.app.savedState",
  ]
end
