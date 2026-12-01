cask "cueprise" do
  arch arm: "arm64", intel: "x64"

  version "1.1.4"
  sha256 arm:   "24619f708bb29f94c45a15b59dc52af4b0a310c9869ca741151e9f4494c8e5bc",
         intel: "89cdc5896cfdc077bc412faac560e9c37619cd1eb5d92b491d06f655ad32fbe9"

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
