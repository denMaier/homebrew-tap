cask "learnharness" do
  version "0.9.2"
  sha256 "184e160ea83227254a1a79f3b27ad33592b89c15666d5588537d0239ae83dbb7"

  url "https://github.com/amosblomqvist/learnharness/releases/download/v#{version}/LearnHarness-#{version}-arm64.dmg"
  name "LearnHarness"
  desc "Agent harness for learning difficult things"
  homepage "https://github.com/amosblomqvist/learnharness"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "LearnHarness.app"

  uninstall quit: "com.learnharness.LearnHarness"

  zap trash: [
    "~/Library/Application Support/LearnHarness",
    "~/Library/Caches/com.learnharness.LearnHarness",
    "~/Library/Caches/com.learnharness.LearnHarness.ShipIt",
    "~/Library/Caches/learnharness-updater",
    "~/Library/HTTPStorages/com.learnharness.LearnHarness",
    "~/Library/Preferences/com.learnharness.LearnHarness.plist",
  ]
end
