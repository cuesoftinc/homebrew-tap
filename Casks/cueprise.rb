cask "cueprise" do
  arch arm: "arm64", intel: "x64"

  version "1.1.3"
  sha256 arm:   "dfd10fadb35ff2ea29ee6ed1595741194831e93a29e60bcd4792b2960ccac08c",
         intel: "f254b0ce8160a9b66272445daa4cc28ff5f991080b0786d274e8dc869959ed5e"

  url "https://github.com/cuesoftinc/homebrew-tap/releases/download/cueprise-v#{version}/Cueprise-#{version}-mac-#{arch}.zip"
  name "Cueprise"
  desc "Desktop app for Cueprise tills and their devices"
  homepage "https://cueprise.cuesoft.io/"

  depends_on macos: :monterey

  app "Cueprise.app"

  zap trash: [
    "~/Library/Application Support/Cueprise",
    "~/Library/Logs/Cueprise",
    "~/Library/Preferences/io.cuesoft.cueprise.plist",
    "~/Library/Saved Application State/io.cuesoft.cueprise.savedState",
  ]
end
