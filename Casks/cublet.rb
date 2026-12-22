cask "cublet" do
  arch arm: "arm64", intel: "x64"

  version "0.8.0"
  sha256 arm:   "1b670832ed45fa5f245539ce8ad71996450d5301c7bd534ec7368d44952f09c5",
         intel: "62cef6dd5ba992d4d51b81b2e7b6fbe5a75adc669a4f9d6f503bf6cdf277c25c"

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
