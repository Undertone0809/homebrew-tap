cask "cublet" do
  arch arm: "arm64", intel: "x64"

  version "0.6.5"
  sha256 arm:   "197454feac743347d09b1fc13aec611cd753c3010752db914162482caa21e5c3",
         intel: "ddfa33c579c03b2c33041ffa126c45f7eaebf90ed01118628f523b8f701d587e"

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
