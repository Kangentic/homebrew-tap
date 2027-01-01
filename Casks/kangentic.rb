cask "kangentic" do
  arch arm: "arm64", intel: "x64"

  version "0.77.0"
  sha256 arm:   "ba262992665dcb2cfbdd1d469a2f21f154cc892b6bd98b0d72399cf60ca8f068",
         intel: "3dc1515e91c26e23cacfd9b93f07c9276e402ea02aaf4789b1e1c8a3f9827c29"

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
