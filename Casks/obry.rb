cask "obry" do
  version "1.4.3"
  sha256 "3d562115810b188dcefd544759743ba07f2d1cad43607000db5ac6190f350208"

  url "https://github.com/sneqqy/obry/releases/download/v#{version}/Obry.dmg"
  name "Obry"
  desc "Menu bar app that turns screen captures into floating, dockable cards"
  homepage "https://obry.app/"

  livecheck do
    url "https://raw.githubusercontent.com/sneqqy/obry/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Obry.app"

  uninstall quit: "app.obry.mac"

  zap trash: [
    "~/Library/Application Support/Obry",
    "~/Library/Caches/app.obry.mac",
    "~/Library/HTTPStorages/app.obry.mac",
    "~/Library/Preferences/app.obry.mac.plist",
    "~/Library/Saved Application State/app.obry.mac.savedState",
    "~/Library/WebKit/app.obry.mac",
  ]
end
