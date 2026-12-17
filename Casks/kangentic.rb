cask "kangentic" do
  arch arm: "arm64", intel: "x64"

  version "0.73.0"
  sha256 arm:   "4e75656f1eb0607ed722dc348bf8f65d474860914d058244d0c5a033a4edf761",
         intel: "28a5790c668d5274eb731bea5850cab3e3708e2a36b78f03d845d89e661e73cc"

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
