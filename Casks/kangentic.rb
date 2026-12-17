cask "kangentic" do
  arch arm: "arm64", intel: "x64"

  version "0.73.1"
  sha256 arm:   "3ff76c6e2471794ad83e1b036bbe8ceaf76223c1352d463cbf3c577ae81db213",
         intel: "8860fa49c069a5e597f0ae5cbf3ed21994f10b085f2e3af6b3e92ed97c3f34f2"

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
