cask "tinystream" do
  version "0.1.0"
  sha256 "ac4e2b6425ddb8940c6935533dca55dc16edabc136e2c184613dccea510590ca"

  url "https://github.com/frzzyone/tinystream/releases/download/v#{version}/TinyStream.zip"
  name "TinyStream"
  desc "Player for Ace Stream links"
  homepage "https://github.com/frzzyone/tinystream"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "TinyStream.app"

  uninstall quit: "com.frzzy.tinystream"

  zap trash: [
    "~/Library/Application Support/TinyStream",
    "~/Library/Caches/com.frzzy.tinystream",
    "~/Library/HTTPStorages/com.frzzy.tinystream",
    "~/Library/Preferences/com.frzzy.tinystream.plist",
  ]
end
