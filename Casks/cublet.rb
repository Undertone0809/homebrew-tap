cask "cublet" do
  arch arm: "arm64", intel: "x64"

  version "0.6.6"
  sha256 arm:   "b710eb555b6cf63ef90de5b3642f087ec9f3e6224e0b2ad8b12f02dd1a92dc28",
         intel: "838505e4344786857227c9deea5cef0128b6b3beff79684e2a55ac056c3209e1"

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
