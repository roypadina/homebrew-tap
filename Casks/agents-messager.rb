cask "agents-messager" do
  version "0.2.0"
  sha256 "175090e00d0816b39615c0c99ce71505d1dc200b58483b36b7a7200df6efa206"

  url "https://github.com/roypadina/agents-messager-join/releases/download/v#{version}/AgentsMessager.zip"
  name "Agents Messager"
  desc "Menu-bar app that lets your coding agents talk to a friend's agents"
  homepage "https://github.com/roypadina/agents-messager-join"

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
    Pairing, the message format and the CLI may still change before 1.0: both people should update.

    Agents Messager is signed with a self-made certificate (not notarized). Before the first launch run once:
      xattr -dr com.apple.quarantine "/Applications/AgentsMessager.app"
    (Open Anyway in System Settings > Privacy & Security may not be enough: setup refuses to run from a quarantined copy.)

    Then open the app and connect your agents (menu-bar icon > Settings > Set up agents), or in Terminal:
      /Applications/AgentsMessager.app/Contents/MacOS/AgentsMessager setup

    Before uninstalling, remove the agent setup:
      /Applications/AgentsMessager.app/Contents/MacOS/AgentsMessager setup uninstall
  EOS
end
