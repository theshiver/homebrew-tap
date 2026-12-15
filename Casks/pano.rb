cask "pano" do
  version "1.2.0"
  sha256 "4bc6f8c9c3c49dcbd8ff59c4e61a75e60fcf0f5be7d1aa5ea3339510ce765c35"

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
