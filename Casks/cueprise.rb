cask "cueprise" do
  arch arm: "arm64", intel: "x64"

  version "1.1.11"
  sha256 arm:   "220a6142863657d5ef6dc58ff4f0ef43dd5901fd5d8491cb6e3b8dc377279c9f",
         intel: "65988c422dd889589fea2a5f7ebdb9f7ed2861d9bd3cb94e011e55b2c28ccc6c"

  url "https://github.com/cuesoftinc/homebrew-tap/releases/download/cueprise-v#{version}/Cueprise-#{version}-mac-#{arch}.zip"
  name "Cueprise"
  desc "Desktop app for Cueprise tills and their devices"
  homepage "https://cueprise.cuesoft.io/"

  depends_on macos: :ventura

  app "Cueprise.app"

  zap trash: [
    "~/Library/Application Support/Cueprise",
    "~/Library/Logs/Cueprise",
    "~/Library/Preferences/io.cuesoft.cueprise.plist",
    "~/Library/Saved Application State/io.cuesoft.cueprise.savedState",
  ]
end
