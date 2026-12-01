cask "dockanchor" do
  version "2.3.0"
  sha256 "2a507099bd21215950feb61c287450875f866ade5e07abd79be6ce84e93542f8"

  url "https://github.com/trendelkamp/DockAnchor/releases/download/v#{version}/DockAnchor-#{version}.zip"
  name "DockAnchor"
  desc "Keeps the Dock anchored to one display in multi-monitor setups"
  homepage "https://github.com/trendelkamp/DockAnchor"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "DockAnchor.app"

  uninstall quit: "net.trendelkamp.DockAnchor"

  zap trash: [
    "~/Library/Application Support/DockAnchor",
    "~/Library/Preferences/bwyatt.DockAnchor.plist",
    "~/Library/Preferences/net.trendelkamp.DockAnchor.plist",
  ]
end
