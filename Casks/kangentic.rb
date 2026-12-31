cask "kangentic" do
  arch arm: "arm64", intel: "x64"

  version "0.76.0"
  sha256 arm:   "35af667ffde5386c73d468e26f8c95c1a663ac70b4698eb635a5da15761ff9c1",
         intel: "6f3ae61cb182ec7cda080d7409e060c8bc7fdf874e19c53004d944db2a19c4ef"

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
