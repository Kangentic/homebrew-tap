cask "kangentic" do
  arch arm: "arm64", intel: "x64"

  version "0.75.1"
  sha256 arm:   "2a44bb8261a342afb840188dbbae6d1b5512c5ba321e175cf835b91e9d31ca3a",
         intel: "9a47eaf0c4f9747d4e07d9e87b7570e33be818fb71abb9d4865fefb16b4bafac"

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
