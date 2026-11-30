cask "tinykey" do
  version "2.1.1"
  sha256 "d300c1f9feffa05838a18ac3d73e75273ef43842c9cd6c0e982b4dfe81308d52"

  url "https://github.com/frzzyone/tinykey/releases/download/v#{version}/Tinykey.zip"
  name "Tinykey"
  desc "Vietnamese input method based on OpenKey"
  homepage "https://github.com/frzzyone/tinykey"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Tinykey.app"

  uninstall quit: "io.github.frzzyone.tinykey"

  zap trash: "~/Library/Preferences/io.github.frzzyone.tinykey.plist"
end
