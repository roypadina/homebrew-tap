cask "agents-messager" do
  version "0.6.1"
  sha256 "3a517daa12078aa92fd694bedb9872ea85055a2cf75fa40206396d2b5d2f8e2b"

  url "https://github.com/roypadina/agents-messager/releases/download/v#{version}/AgentsMessager.zip"
  name "Agents Messager"
  desc "Menu-bar app that lets your coding agents talk to a friend's agents"
  homepage "https://github.com/roypadina/agents-messager"

  auto_updates true
  depends_on macos: :sonoma

  app "AgentsMessager.app"

  zap trash: [
    "~/Library/Application Support/AgentsMessager",
    "~/Library/Caches/com.padina.agentsmessager",
    "~/Library/HTTPStorages/com.padina.agentsmessager",
    "~/Library/Preferences/com.padina.agentsmessager.plist",
  ]

  caveats <<~EOS
    Different versions keep working together; update both sides to get new features such as files in a session.

    Agents Messager is signed with a self-made certificate (not notarized). Before the first launch run once:
      xattr -dr com.apple.quarantine "/Applications/AgentsMessager.app"
    (Open Anyway in System Settings > Privacy & Security may not be enough: setup refuses to run from a quarantined copy.)

    Then open the app and your agents are set up on the first launch (redo it from menu-bar icon > Settings > Set up agents), or in Terminal:
      /Applications/AgentsMessager.app/Contents/MacOS/AgentsMessager setup

    Before uninstalling, remove the agent setup:
      /Applications/AgentsMessager.app/Contents/MacOS/AgentsMessager setup uninstall
  EOS
end
