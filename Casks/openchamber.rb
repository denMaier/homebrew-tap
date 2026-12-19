cask "openchamber" do
  arch arm: "arm64", intel: "x64"

  version "2.11.0"
  sha256 arm: "71075a12cd28fa04dba314b8ba48bf7f72f9d81fa9d2fdd2a0be427b78747414",
         intel: "8821b01b8ab887a232e053f274ecd977108aa170ce65f5d966f100563dd5b21a"

  url "https://github.com/openchamber/openchamber/releases/download/v#{version}/OpenChamber-#{version}-mac-#{arch}.dmg"
  name "OpenChamber"
  desc "Desktop and web interface for OpenCode AI agent"
  homepage "https://github.com/openchamber/openchamber"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "OpenChamber.app"
end
