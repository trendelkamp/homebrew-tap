cask "dockanchor" do
  version "2.3.4"
  sha256 "f8e735449e8942c33f743d3f51c35cb5f085a40d23dae91f31c1c2b0d65381e2"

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
