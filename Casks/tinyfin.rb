cask "tinyfin" do
  version "1.5.0"
  sha256 "b0419ffc8937144ba3154ec806d5fb0f518171df44fd9ffd1de18f890ba4cf1a"

  url "https://github.com/frzzyone/tinyfin/releases/download/v#{version}/Tinyfin-#{version}.dmg"
  name "Tinyfin"
  desc "Client for Jellyfin media servers"
  homepage "https://github.com/frzzyone/tinyfin"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Tinyfin.app"

  uninstall quit: "app.tinyjellyfin.TinyJellyfin"

  zap trash: [
    "~/Library/Caches/app.tinyjellyfin.TinyJellyfin",
    "~/Library/HTTPStorages/app.tinyjellyfin.TinyJellyfin",
    "~/Library/Preferences/app.tinyjellyfin.TinyJellyfin.plist",
  ]
end
