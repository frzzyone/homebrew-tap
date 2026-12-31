cask "tinymail" do
  version "1.1"
  sha256 "9f26585e8f57b0b40395944c78739527cd40e1211c96cbcb538d3e66b02753a4"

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
