cask "pano" do
  version "1.2.1"
  sha256 "74135cc318e772a3cf10a5d78cdb60006f81bec7e2e7fc8ec5089a8f3fa11dae"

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
