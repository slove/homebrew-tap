cask "tether" do
  version "0.1.5"
  sha256 "c8e5e26adf3ad65c21ca9dd664a5e7c40495ccf2d592f5894e491020d2e8fb58"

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
