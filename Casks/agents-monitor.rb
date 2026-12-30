cask "agents-monitor" do
  version "1.26.0"
  sha256 "bcce42330248945b3ea88581fb84fc2281f9be1be5defb071f3a7c8addccf852"

  url "https://github.com/roypadina/AgentsMonitor/releases/download/v#{version}/AgentsMonitor.zip"
  name "Agents Monitor"
  desc "Menu-bar monitor for Claude Code, Codex, OpenRouter and Anthropic API usage"
  homepage "https://github.com/roypadina/AgentsMonitor"

  auto_updates true
  depends_on macos: :sonoma

  app "AgentsMonitor.app"
  binary "#{appdir}/AgentsMonitor.app/Contents/Helpers/agents-monitor"

  zap trash: [
    "~/Library/Application Support/AgentsMonitor",
    "~/Library/Preferences/com.roy.agentsmonitor.plist",
    "~/Library/Preferences/com.roy.claudemonitor.plist",
  ]

  caveats <<~EOS
    Agents Monitor is signed with the developer's own certificate (not notarized), so on first launch macOS may block it.
    On macOS 15+ open it once, then click "Open Anyway" in System Settings > Privacy & Security, or run once:
      xattr -dr com.apple.quarantine "/Applications/AgentsMonitor.app"

    From 1.9.0 the app updates itself (Settings > About > Check for Updates…).

    Renamed from claude-monitor. If you had that cask installed, remove the old app and
    its stale login item:
      brew uninstall --cask claude-monitor
      rm -rf /Applications/ClaudeMonitor.app
    Your accounts, settings and alert history migrate across automatically on first launch.
  EOS
end
