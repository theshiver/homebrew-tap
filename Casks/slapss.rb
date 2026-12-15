cask "slapss" do
  version "2.4.2"
  sha256 "0de685830f98acbb90079242a7610a0b7d94e05f16c855b7e1e3309cc99e6acd"

  url "https://github.com/theshiver/slapss-app/releases/download/v#{version}/Slapss-#{version}.zip"
  name "Slapss"
  desc "Full-screen meeting alerts in the menu bar"
  homepage "https://slapss-app.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "slapss.app"

  uninstall quit: "com.cancetin.slapss"

  zap trash: "~/Library/Containers/com.cancetin.slapss"

  caveats <<~EOS
    If Slapss is already installed from the Mac App Store, remove that copy first.
  EOS
end
