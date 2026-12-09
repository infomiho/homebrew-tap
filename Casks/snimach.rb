cask "snimach" do
  version "0.1.5"
  sha256 "d8d2a146c74a1157df1e573ac4b435b81b3c50b1b2c614925d39107011d4afc6"

  url "https://github.com/infomiho/snimach/releases/download/v#{version}/Snimach-#{version}-macOS-arm64.dmg"
  name "Snimach"
  desc "Menubar screenshots: capture with a hotkey, annotate, and paste"
  homepage "https://snimach.miho.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Snimach.app"

  uninstall quit:       "dev.twoducks.snimach",
            login_item: "Snimach"

  zap trash: [
    "~/Library/Application Support/Snimach",
    "~/Library/Caches/dev.twoducks.snimach",
    "~/Library/HTTPStorages/dev.twoducks.snimach",
    "~/Library/Preferences/dev.twoducks.snimach.plist",
  ]
end
