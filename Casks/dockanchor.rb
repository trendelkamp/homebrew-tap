cask "dockanchor" do
  version "2.3.1"
  sha256 "79f13f3835ce010ff3e50e13c27669ecf764bf08b7463ca2ae11f089c39766d9"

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
