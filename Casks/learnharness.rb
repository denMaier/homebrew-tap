cask "learnharness" do
  version "0.9.3"
  sha256 "4b3f01a8df8b4c36e399b21efdbe59d4349dbde83c46272f3da093e13fce0b7d"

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
