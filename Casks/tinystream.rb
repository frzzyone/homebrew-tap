cask "tinystream" do
  version "0.1.2"
  sha256 "e46ed0a9c7fe3b39f5f89a54fccc771080662afddfdaaf72d35f0e7ccd28a4c9"

  url "https://github.com/frzzyone/tinystream/releases/download/v#{version}/Tinystream.zip"
  name "Tinystream"
  desc "Player for Ace Stream links"
  homepage "https://github.com/frzzyone/tinystream"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Tinystream.app"

  uninstall quit: "com.frzzy.tinystream"

  zap trash: [
    "~/Library/Application Support/TinyStream",
    "~/Library/Caches/com.frzzy.tinystream",
    "~/Library/HTTPStorages/com.frzzy.tinystream",
    "~/Library/Preferences/com.frzzy.tinystream.plist",
  ]
end
