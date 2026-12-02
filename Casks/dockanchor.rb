cask "dockanchor" do
  version "2.3.3"
  sha256 "bc1c851117bceb982cc89774bb9718fe5bb2d67d3f370e185d348c0b8657570c"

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
