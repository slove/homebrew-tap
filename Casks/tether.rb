cask "tether" do
  version "0.1.4"
  sha256 "a288662f5ce5fb8a7f7c4a48fc84fb7555a946e09abd5c698fe0850262eb51d2"

  url "https://github.com/slove/tether/releases/download/v#{version}/Tether-#{version}.dmg"
  name "Tether"
  desc "Fast native macOS terminal, SSH, SFTP, and database workspace"
  homepage "https://github.com/slove/tether"

  depends_on macos: :ventura

  app "Tether.app"

  zap trash: [
    "~/Library/Application Support/Tether",
    "~/Library/Application Support/info.slove.Tether",
    "~/Library/Caches/info.slove.Tether",
    "~/Library/Preferences/info.slove.Tether.plist",
    "~/Library/Saved Application State/info.slove.Tether.savedState",
  ]
end
