cask "slapss" do
  version "2.4.1"
  sha256 "9db06d5a879e9267873f44e9c22516cd62449d1dd26fb4d45afedeeeafefc373"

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
