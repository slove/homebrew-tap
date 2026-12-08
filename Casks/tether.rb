cask "tether" do
  version "0.1.0"
  sha256 "f9f4610ec110ca402aedb48500ed94769f51179d08ab6f7bc8d481c61a204580"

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
    "~/Library/Application Support/ge.cangbao.Tether",
    "~/Library/Caches/ge.cangbao.Tether",
    "~/Library/Preferences/ge.cangbao.Tether.plist",
    "~/Library/Saved Application State/ge.cangbao.Tether.savedState",
  ]
end
