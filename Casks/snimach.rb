cask "snimach" do
  version "0.1.4"
  sha256 "e90f80bd32a8464d6d3d3bfaac118afc5a215c48c58d1b1f58d6924b69ce17da"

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
