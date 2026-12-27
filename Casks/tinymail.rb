cask "tinymail" do
  version "1.0.1"
  sha256 "f593e88ffa18e6c732338e76fcce3d4ba8a2a1aa8930b8e08d8f19c333ecf5e6"

  url "https://github.com/frzzyone/tinymail/releases/download/v#{version}/Tinymail.zip"
  name "Tinymail"
  desc "Menu bar app for JMAP mail"
  homepage "https://github.com/frzzyone/tinymail"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Tinymail.app"

  uninstall quit: "com.frzzy.tinymail.mac"

  zap trash: [
    "~/Library/Application Scripts/com.frzzy.tinymail.mac",
    "~/Library/Containers/com.frzzy.tinymail.mac",
  ]
end
