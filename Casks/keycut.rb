cask "keycut" do
  version "0.1.1"
  sha256 "a22bed5e71b543e5bbd7612dbf0b3487ac03852d8455a8ee5a6231aac3011aed"

  url "https://github.com/roypadina/KeyCut/releases/download/v#{version}/KeyCut.zip"
  name "KeyCut"
  desc "Menu-bar registry of the keyboard shortcuts you choose to keep"
  homepage "https://github.com/roypadina/KeyCut"

  auto_updates true
  depends_on macos: :sonoma

  app "KeyCut.app"
  binary "#{appdir}/KeyCut.app/Contents/Helpers/keycut"

  zap trash: [
    "~/Library/Application Support/KeyCut",
    "~/Library/Preferences/com.padina.keycut.plist",
  ]

  caveats <<~EOS
    KeyCut is self-signed with a stable identity (not notarized), so on first launch macOS may block it.
    Open System Settings > Privacy & Security, scroll down and click Open Anyway next to KeyCut, or run once:
      xattr -dr com.apple.quarantine "/Applications/KeyCut.app"
  EOS
end
