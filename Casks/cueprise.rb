cask "cueprise" do
  arch arm: "arm64", intel: "x64"

  version "1.1.10"
  sha256 arm:   "58480fb70167f880d6144005de8a2d360af46fba36967da05ce590308483b0f4",
         intel: "5001bfe63c9f8a49f82c071b4407efe14cdea15c551a1f5d753f5dd6d97eda5d"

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
