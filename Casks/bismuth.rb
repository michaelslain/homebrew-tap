# frozen_string_literal: true

# Installs the newest published Bismuth release: each release uploads its Mac dmgs a second time
# under these version-less names (michaelslain/bismuth, scripts/release/assets.ts latestDmgName),
# and the app updates itself after that, so this file needs no change per release.
cask "bismuth" do
  arch arm: "arm64", intel: "intel"

  version :latest
  sha256 :no_check

  url "https://github.com/michaelslain/bismuth/releases/latest/download/Bismuth_macos_#{arch}.dmg"
  name "Bismuth"
  desc "Local-first knowledge vault with a live graph, bases and AI chat"
  homepage "https://github.com/michaelslain/bismuth"

  auto_updates true
  depends_on :macos

  app "Bismuth.app"

  uninstall launchctl: "com.bismuth.daemon"

  zap trash: [
    "~/.bismuth",
    "~/Library/Application Support/com.bismuth.app",
    "~/Library/Caches/com.bismuth.app",
    "~/Library/LaunchAgents/com.bismuth.daemon.plist",
    "~/Library/Preferences/com.bismuth.app.plist",
    "~/Library/WebKit/com.bismuth.app",
  ]

  caveats <<~EOS
    Bismuth is not notarized yet, so macOS refuses the first open.
    Open it once, then go to System Settings > Privacy & Security and click Open Anyway,
    or run:
      xattr -dr com.apple.quarantine #{appdir}/Bismuth.app
  EOS
end
