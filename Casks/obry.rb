cask "obry" do
  version "1.4.2"
  sha256 "83653646aa559d2ed7f1acfe426918b5752f0b6ae9d1c5d628ce6e45e7a5100a"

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
