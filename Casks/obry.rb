cask "obry" do
  version "1.4.0"
  sha256 "a5a4e46729c5aebf309c4818ff7b5e4b27bbc30e7df526ba4a6b0ca0fdaf4490"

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
