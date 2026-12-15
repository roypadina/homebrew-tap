cask "agents-messager" do
  version "0.1.2"
  sha256 "30ba5961169141fff930bfab5db6c0ec9fdbfb9c6296aef277de2b75d9a38366"

  url "https://github.com/roypadina/agents-messager-join/releases/download/v#{version}/AgentsMessager.zip"
  name "Agents Messager"
  desc "BETA: Menu-bar chat that lets your coding agents talk to a friend's agents"
  homepage "https://github.com/roypadina/agents-messager-join"

  depends_on macos: :sonoma

  app "AgentsMessager.app"

  zap trash: [
    "~/Library/Application Support/AgentsMessager",
    "~/Library/Caches/com.padina.agentsmessager",
    "~/Library/HTTPStorages/com.padina.agentsmessager",
    "~/Library/Preferences/com.padina.agentsmessager.plist",
  ]

  caveats <<~EOS
    BETA: pairing, the message format and the CLI may still change before 1.0.

    Agents Messager is signed with a self-made certificate (not notarized). Before the first launch run once:
      xattr -dr com.apple.quarantine "/Applications/AgentsMessager.app"
    (Open Anyway in System Settings > Privacy & Security may not be enough: setup refuses to run from a quarantined copy.)

    Then open the app and connect your agents (menu-bar icon > Settings > Set up agents), or in Terminal:
      /Applications/AgentsMessager.app/Contents/MacOS/AgentsMessager setup

    Before uninstalling, remove the agent setup:
      /Applications/AgentsMessager.app/Contents/MacOS/AgentsMessager setup uninstall
  EOS
end
