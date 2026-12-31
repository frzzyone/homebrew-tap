cask "tinyfin" do
  version "1.5.1"
  sha256 "d2c69dd0b4df7915b5d3a32c24596363087fedcbcdab2fb442876cab697bcab0"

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
