cask "tinykey" do
  version "2.1.4"
  sha256 "42919780cfcaf0fc32c52a2844a9619d3495921b61c775baf7d667e2a17e4971"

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
