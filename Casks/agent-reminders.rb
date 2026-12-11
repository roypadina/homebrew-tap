cask "agent-reminders" do
  version "0.2.0"
  sha256 "ee9540af4cf2ac633b959c33dc8dc6998c94406e1ffd2a60ef4d79ac62dbb96b"

  url "https://github.com/roypadina/AgentReminders/releases/download/v#{version}/AgentReminders.zip"
  name "Agent Reminders"
  desc "BETA: Menu-bar reminders that bring coding-agent sessions back"
  homepage "https://github.com/roypadina/AgentReminders"

  auto_updates true
  depends_on macos: :sonoma

  app "AgentReminders.app"
  binary "#{appdir}/AgentReminders.app/Contents/MacOS/AgentReminders", target: "agent-reminders"

  zap trash: [
    "~/Library/Application Support/Agent Reminders",
    "~/Library/Caches/com.padina.agentreminders",
    "~/Library/HTTPStorages/com.padina.agentreminders",
    "~/Library/Preferences/com.padina.agentreminders.plist",
  ]

  caveats <<~EOS
    Agent Reminders is signed with a self-made certificate (not notarized), so macOS may block it on first launch.
    Open System Settings > Privacy & Security, scroll down and click Open Anyway next to Agent Reminders, or run once:
      xattr -dr com.apple.quarantine "/Applications/AgentReminders.app"

    Before uninstalling, remove the agent setup (Settings > Agents, or once per agent):
      agent-reminders setup uninstall --claude
      agent-reminders setup uninstall --codex
    The optional ntfy token is stored in your login keychain (items com.padina.agentreminders.*);
    remove them from Keychain Access when uninstalling.
  EOS
end
