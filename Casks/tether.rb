cask "tether" do
  version "0.1.0"
  sha256 "c6a9cf1f1ed3de0ef7d03235a1b7de718a83746888cc6cf25304bfcbba33d1ba"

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
