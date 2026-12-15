cask "tether" do
  version "0.1.7"
  sha256 "caa94c530064cb974fa19de2776fb246eb3ac7a1ce1503a7d0a1bd799b6774cb"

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
