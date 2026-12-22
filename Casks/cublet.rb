cask "cublet" do
  arch arm: "arm64", intel: "x64"

  version "0.8.1"
  sha256 arm:   "7d60a6ff645cac7bb0d3a9037ab66d866b4f9745df4fed98b1cba687bf9f63ac",
         intel: "dc8c5acca0f536bea959654b51a2c8d6c10182e17bd5647aa4b74c8ed12a7237"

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
