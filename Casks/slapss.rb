cask "slapss" do
  version "2.4.3"
  sha256 "c51cda813e3714c1bab23cd886225ff99f37d866bd7fbb262ce6ba5bab4f0395"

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
