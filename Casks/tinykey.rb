cask "tinykey" do
  version "2.1.2"
  sha256 "52a8b198d126fdbd6bcea6419f29f63abf7d75004b882f9b6fae2e64192bcdba"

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
