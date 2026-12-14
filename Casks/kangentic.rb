cask "kangentic" do
  arch arm: "arm64", intel: "x64"

  version "0.72.0"
  sha256 arm:   "31bd212764a809a3fef0e649ef22e7925c62cb1986c96b03bbd8b6dacda4ee79",
         intel: "56a90588f177c15bdb50b4f35f5934b7caa76fca28cccaedb8574c5b1eb3d9cf"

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
