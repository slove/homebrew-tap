cask "tether" do
  version "0.1.0"
  sha256 "62b6243bb0cec64e20af1072a06301485af87ff6d7a6de9ad1d543dcaa2f48e0"

  url "https://github.com/slove/Tether/releases/download/v#{version}/Tether-#{version}.dmg"
  name "Tether"
  desc "Fast native macOS terminal, SSH, SFTP, and database workspace"
  homepage "https://github.com/slove/Tether"

  depends_on macos: ">= :ventura"

  app "Tether.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Tether.app"],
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
