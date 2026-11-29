cask "cueprise" do
  arch arm: "arm64", intel: "x64"

  version "1.1.2"
  sha256 arm:   "f0541e37a333f5c35c70167a5d6a1a9501f7fe8fe4a1e9bff6d536f7eb75da7b",
         intel: "4fd6e53685c00eb6e38622b968c313efc7af1ad713736b415a57fe813bdf272c"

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
