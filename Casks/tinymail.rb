cask "tinymail" do
  version "1.0"
  sha256 "7a6ce9f2085ebebf4123e88c53f75ee92c41c178aa7bf551af242d7df8254282"

  url "https://github.com/frzzyone/tinymail/releases/download/v#{version}/TinyMail.zip"
  name "TinyMail"
  desc "Menu bar app for JMAP mail"
  homepage "https://github.com/frzzyone/tinymail"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "TinyMail.app"

  uninstall quit: "com.frzzy.tinymail.mac"

  zap trash: [
    "~/Library/Application Scripts/com.frzzy.tinymail.mac",
    "~/Library/Containers/com.frzzy.tinymail.mac",
  ]
end
