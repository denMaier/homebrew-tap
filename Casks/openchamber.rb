cask "openchamber" do
  arch arm: "arm64", intel: "x64"

  version "2.10.1"
  sha256 arm: "0f01745a4a0c24faee23dfbff23e375a949309e192308e3b8541ccc5722efbd9",
         intel: "1f76816e7efc0a5cf4fd69ebfd55a6080ee63ddcd283b09e7b94ce8bf2e7d19a"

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
