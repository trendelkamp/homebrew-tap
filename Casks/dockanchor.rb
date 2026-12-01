cask "dockanchor" do
  version "2.2.1"
  sha256 "8179d878616a1c2de3e33a2a84b597b50f43560e9b459e0dab43d7c19fa8be8a"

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

  zap trash: [
    "~/Library/Application Support/DockAnchor",
    "~/Library/Preferences/bwyatt.DockAnchor.plist",
  ]
end
