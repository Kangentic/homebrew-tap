cask "kangentic" do
  arch arm: "arm64", intel: "x64"

  version "0.74.0"
  sha256 arm:   "89bef372c3159f7707cc14058a9c9d2df196cd66926a8fcfa7c0b7a3a256ebaa",
         intel: "7f9aa6961e9ff5aa2849916d86d2d4ad07be61ee0398cbb711be08e788892171"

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
