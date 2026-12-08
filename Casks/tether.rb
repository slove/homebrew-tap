cask "tether" do
  version "0.1.0"
  sha256 "5e32e5c6816821290479a9562f2a2fd552f19820105610ed5999c211c9d36b5f"

  url "https://github.com/slove/tether/releases/download/v#{version}/Tether-#{version}.dmg"
  name "Tether"
  desc "Fast native macOS terminal, SSH, SFTP, and database workspace"
  homepage "https://github.com/slove/tether"

  depends_on macos: :ventura

  app "Tether.app"

  postflight_steps do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "/Applications/Tether.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Tether",
    "~/Library/Application Support/info.slove.Tether",
    "~/Library/Caches/info.slove.Tether",
    "~/Library/Preferences/info.slove.Tether.plist",
    "~/Library/Saved Application State/info.slove.Tether.savedState",
  ]
end
