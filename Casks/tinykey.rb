cask "tinykey" do
  version "2.1.0"
  sha256 "7634ff0b7da0f2fe87b441ed9c5ce8aac1181728649d2e6638cf22ec02c523f5"

  url "https://github.com/frzzyone/tinykey/releases/download/v#{version}/Tinykey.zip"
  name "Tinykey"
  desc "Vietnamese input method based on OpenKey"
  homepage "https://github.com/frzzyone/tinykey"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Tinykey.app"

  uninstall quit: "io.github.frzzyone.tinykey"

  zap trash: "~/Library/Preferences/io.github.frzzyone.tinykey.plist"
end
