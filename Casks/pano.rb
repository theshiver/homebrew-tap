cask "pano" do
  version "1.1.2"
  sha256 "5dde60bd8a32fe4e19b4a6a5a337a8a790ea855154349b1f5dd23bafc0449c8f"

  url "https://github.com/theshiver/pano-app/releases/download/v#{version}/Pano-#{version}.dmg"
  name "Pano"
  desc "Free, open-source, local-only clipboard manager for macOS"
  homepage "https://pano-app.com/"
  auto_updates true

  depends_on macos: ">= :sequoia"

  app "Pano.app"

  zap trash: [
    "~/Library/Application Support/Pano",
    "~/Library/Preferences/com.cancetin.pano.plist",
  ]
end
