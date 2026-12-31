cask "ntfybar" do
  version "1.19.0"
  sha256 "20c4d7e5f2996aae1bef6a473cbe0eac0082e331328e12c7dbec18d369fa5330"

  url "https://github.com/roypadina/NtfyBar/releases/download/v#{version}/NtfyBar.zip"
  name "NtfyBar"
  desc "Menu bar client for ntfy with popups, rules, commands and sandboxed plugins"
  homepage "https://github.com/roypadina/NtfyBar"

  auto_updates true
  depends_on macos: :sonoma

  app "NtfyBar.app"
  binary "#{appdir}/NtfyBar.app/Contents/MacOS/NtfyBar", target: "ntfybar"

  zap trash: [
    "~/Library/Application Support/NtfyBar",
    "~/Library/Preferences/com.padina.ntfybar.plist",
  ]

  caveats <<~EOS
    NtfyBar is signed with the developer's own certificate (not notarized), so on first launch macOS may block it.
    Open System Settings > Privacy & Security and click Open Anyway (right-click > Open no longer works on macOS 15+), or run once:
      xattr -dr com.apple.quarantine "/Applications/NtfyBar.app"
  EOS
end
