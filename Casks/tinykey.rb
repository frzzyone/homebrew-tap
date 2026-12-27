cask "tinykey" do
  version "2.1.3"
  sha256 "3f7dfb87bf9252fa8bbd1a71f755405a090fead046f0590e47c2c5484d8ac414"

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
