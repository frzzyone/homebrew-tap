cask "tinystream" do
  version "0.1.1"
  sha256 "e9299475818a6fb01aef0432d75a6af1c665f70d8e0d394d10f50ca8ad4d0473"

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
