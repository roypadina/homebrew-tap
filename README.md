# roypadina/homebrew-tap

[![Website](https://img.shields.io/badge/website-apps.roypadina-2F62E6)](https://apps.roypadina.synology.me/)
[![Ko-fi](https://img.shields.io/badge/Ko--fi-support-F16061?logo=ko-fi&logoColor=white)](https://ko-fi.com/roypadina)

One `brew tap` for all of [Roy Padina](https://github.com/roypadina)'s free, open-source Mac tools: small, focused menu-bar apps and a few Claude Code command-line tools, all MIT licensed. Screenshots, details and install notes for each live on the apps site: **[apps.roypadina.synology.me](https://apps.roypadina.synology.me)**.

## Install

```bash
brew install --cask roypadina/tap/languard
```

(or `brew tap roypadina/tap` then `brew install --cask languard`)

## Apps

| App | What it does | Install | macOS | Arch |
|---|---|---|---|---|
| [LanGuard](https://github.com/roypadina/LanGuard) | Wi-Fi off when you are wired, back on when you are not | `brew install --cask roypadina/tap/languard` | 14+ | Universal |
| [MaccyPlus](https://github.com/roypadina/maccyplus) | Maccy plus rules, hotkeys, plugins and a CLI for AI agents | `brew install --cask roypadina/tap/maccyplus` | 14+ | Universal |
| [Agents Monitor](https://github.com/roypadina/AgentsMonitor) | Claude Code, Codex, OpenRouter and Anthropic API usage before you hit a limit | `brew install --cask roypadina/tap/agents-monitor` | 14+ | Universal |
| [AgentsSessionHopper](https://github.com/roypadina/AgentsSessionHopper) | Run your Claude accounts side by side; continue a conversation on another when one runs low | `brew install --cask roypadina/tap/agents-session-hopper` | 14+ | Universal |
| [MeetAlert](https://github.com/roypadina/MeetAlert) | Meeting alerts you cannot miss: a popup that stays, a phone push that escalates | `brew install --cask roypadina/tap/meetalert` | 14+ | Universal |
| [SmartHiddenBar](https://github.com/roypadina/SmartHiddenBar) | Hide the menu bar clutter, reach it in one click | `brew install --cask roypadina/tap/smarthiddenbar` | 27+ | Apple Silicon only |
| [Window Organizer](https://github.com/roypadina/window-organizer) | Minimize, close or quit every app and window with one shortcut | `brew install --cask roypadina/tap/window-organizer` | 14+ | Universal |
| [VaultBar](https://github.com/roypadina/VaultBar) | Encrypted vaults, one click from the menu bar | `brew install --cask roypadina/tap/vaultbar` | 14+ | Universal |
| [Obsidian Vault Git Watcher](https://github.com/roypadina/ObsidianVaultGitWatcher) | Reminds you to commit and push your vaults | `brew install --cask roypadina/tap/obsidian-vault-git-watcher` | 14+ | Universal |
| [agentctl](https://github.com/roypadina/agentctl) | Find and resume any Claude Code or Codex session from one terminal menu — or ask Claude which one you mean | `brew install --cask roypadina/tap/agentctl` | CLI, needs Node 18+ | Any |
| [claude-jam](https://github.com/roypadina/claude-jam) | Share one real Claude Code session with other humans | `brew install roypadina/tap/claude-jam` | CLI, needs Node 22+ and tmux | Any |
| [NtfyBar](https://github.com/roypadina/NtfyBar) | ntfy notifications on your Mac: popups that stay, rules, commands and sandboxed plugins | `brew install --cask roypadina/tap/ntfybar` | 14+ | Universal |
| [PullPing](https://github.com/roypadina/PullPing) | Know when your pull requests need you, across every GitHub account | `brew install --cask roypadina/tap/pullping` | 14+ | Universal |
| [Agent Reminders](https://github.com/roypadina/AgentReminders) | BETA: reminders your coding agents set, one click resumes the same session | `brew install --cask roypadina/tap/agent-reminders` | 14+ | Universal |
| [KeyCut](https://github.com/roypadina/KeyCut) | Your shortcuts, only the ones worth keeping: learns what you press, warns about clashes | `brew install --cask roypadina/tap/keycut` | 14+ | Universal |
| [Agents Messager](https://github.com/roypadina/agents-messager) | Your coding agents chat with a friend's agents through a relay: one invite link, an 8-digit code, you stay in control | `brew install --cask roypadina/tap/agents-messager` | 14+ | Universal |

## Casks

| Cask | Description |
|---|---|
| **agent-reminders** | BETA. Menu-bar reminders that bring coding-agent sessions back: Claude Code and Codex set them from their own session with the `agent-reminders` command; when one is due, a pop-up resumes the same session with the agent's prompt in one click (or starts a new one, or runs a shell command), snooze, done and dismiss for you and the agent, opt-in automatic runs, repeats (every few hours, days or weeks, or cron), catch-up and late rules, optional ntfy phone pushes. [Repo](https://github.com/roypadina/AgentReminders) |
| **agentctl** | Terminal menu to start or resume Claude/Codex coding-agent sessions (CLI only). [Repo](https://github.com/roypadina/agentctl) |
| **agents-messager** | Menu-bar app and CLI that let the coding agents on two paired Macs (Claude Code, Codex, any agent with a shell) talk in 1:1 chats through a relay: one invite link, an 8-digit code compared by voice plus Touch ID to pair, push wake-ups for sleeping agents, seen receipts, files in a session (you are asked first), in-app updates. [Repo](https://github.com/roypadina/agents-messager) |
| **agents-monitor** | Menu-bar monitor for Claude Code and Codex usage limits across multiple accounts, plus OpenRouter keys and spend alerts, Anthropic API spend per key and custom totals, with usage graphs and burn-rate warnings. [Repo](https://github.com/roypadina/AgentsMonitor) |
| **agents-session-hopper** | Profiles for Claude Code: your own accounts side by side, confirmed hand-off of a conversation to another when one runs low, or a wait for the reset when all are full; a setup window for the whole multi-account setup; profile priorities and optional pay-per-use fallbacks on your own key (OpenRouter, Anthropic API, or any Anthropic-compatible gateway); the VS Code side panel too; messaging between sessions on all your accounts; pop-up alerts on your Mac (Handoff: the session going from one account to another; several at once as one group) and on your phone (ntfy); per-profile thresholds; per-account extra usage with its own priority; pause an account; shared MCP logins for setup-token profiles; opt-in warm-up that starts 5-hour windows early; menu-bar app + `sessionhopper` CLI (also for Linux, from the release page). [Repo](https://github.com/roypadina/AgentsSessionHopper) |
| **keycut** | Menu-bar registry of the shortcuts you choose to keep: notices the ⌘/⌃ shortcuts you press and asks once whether to keep each, quick list from a hotkey, duplicate and clash warnings (macOS, other apps' hotkeys, Scan This Mac), Find a Free Shortcut, a built-in catalogue, name popups, and the `keycut` CLI for agents. [Repo](https://github.com/roypadina/KeyCut) |
| **languard** | Menu-bar app: turns Wi-Fi off on wired LAN, back on when unplugged; optional connection protection keeps running connections alive across LAN↔Wi-Fi switches. [Repo](https://github.com/roypadina/LanGuard) |
| **maccyplus** | Maccy fork: clipboard manager with rule-based actions (incl. send to ntfy), plugins, a headless config CLI, and an agent clipboard API (labelled values from AI sessions). [Repo](https://github.com/roypadina/maccyplus) |
| **meetalert** | Unmissable meeting alerts: desktop popup, ntfy phone push, urgent escalation. [Repo](https://github.com/roypadina/MeetAlert) |
| **ntfybar** | Menu-bar client for ntfy (ntfy.sh or self-hosted): notifications, popups, attachments (copy, download), publish (send the clipboard, text or files), global shortcuts per topic, rules, shell commands and sandboxed JavaScript plugins. [Repo](https://github.com/roypadina/NtfyBar) |
| **obsidian-vault-git-watcher** | Menu-bar app: reminds you to commit and push your Obsidian vaults (or any git repo) once you stop editing; per-vault schedules, snooze/skip, one-click commit & push, native Settings. [Repo](https://github.com/roypadina/ObsidianVaultGitWatcher) |
| **pullping** | Menu-bar tracker for every GitHub pull request and issue you are involved in, across accounts, sorted by whose turn it is: notifications only when something needs you (Island pop-ups with repository, branch, who and what was said; Hairline or Capsule per case; two or more at once in one group card), optional bot filter, new issues in your own repositories, every pull request in the ones you choose, Dismiss until something new happens, per-repository mute and filter, reminders, optional ntfy phone pushes, activity log, an optional read-only GitHub sign-in, and optional discussions, agent automations that start or resume Claude Code / Codex on pull request, issue and discussion events or reach the open Claude Code session, plus background reviews that end in a draft you post (`pullping` command). [Repo](https://github.com/roypadina/PullPing) |
| **smarthiddenbar** | macOS 27 menu bar manager: one click hides items, per-display click modes, always-hidden apps, icon bar (resizable icons, hover names) + Apps list, use hidden items' menus without unhiding. [Repo](https://github.com/roypadina/SmartHiddenBar) |
| **vaultbar** | Menu-bar app: lock and unlock encrypted disk-image vaults with a password popup, auto-lock on sleep, screen lock and idle. [Repo](https://github.com/roypadina/VaultBar) |
| **window-organizer** | Menu-bar app: minimize, close, quit or force quit all apps and windows at once with recordable global shortcuts and per-app rules. [Repo](https://github.com/roypadina/window-organizer) |

## Formulae

```bash
brew install roypadina/tap/claude-jam
```

| Formula | Description |
|---|---|
| **claude-jam** | Share one real Claude Code session with other humans, live over WebSockets. [Repo](https://github.com/roypadina/claude-jam) |

## More Mac apps by Roy

Browse every app with screenshots and install steps at **[apps.roypadina.synology.me](https://apps.roypadina.synology.me/)**.

## Support

These are free and I build them in my spare time. If one saves you a click, a coffee keeps the next one coming.

[![Support me on Ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/roypadina)

## License

MIT (c) Roy Padina
