cask "cublet" do
  arch arm: "arm64", intel: "x64"

  version "0.7.0"
  sha256 arm:   "19255e6149ffd3cb6956df5a2cb5ff7c193930dde398775f7992128aa42b8165",
         intel: "5ca1c0400b4bf4d95cc5d6c8c37cc58ecee95bc02491db62f4133c6a2b769f50"

  url "https://downloads.cublet.cc/releases/#{version}/#{arch}/Cublet-#{version}-#{arch}.dmg"
  name "Cublet"
  desc "Disk space analyzer, scan diff, and MCP cleaner"
  homepage "https://cublet.cc/"

  livecheck do
    url "https://cublet.cc/releases/latest.json"
    strategy :json do |json|
      json["version"] if json["approved"] == true && json["channel"] == "stable"
    end
  end

  depends_on macos: :ventura

  app "Cublet.app"

  zap trash: [
    "~/Library/Application Support/cublet",
    "~/Library/Caches/com.zeeland.codex-storage-manager.electron",
    "~/Library/Caches/com.zeeland.codex-storage-manager.electron.ShipIt",
    "~/Library/Caches/cublet-updater",
    "~/Library/Preferences/com.zeeland.codex-storage-manager.electron.plist",
  ]
end
