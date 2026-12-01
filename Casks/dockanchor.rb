cask "dockanchor" do
  version "2.3.2"
  sha256 "19fe139e1643c2e268322da531ed10040a7ccca7576eb28b6b0385378c08fe2b"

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
