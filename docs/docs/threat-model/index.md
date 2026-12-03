# Threat model

Who can see what when Igrek runs on your computers and a team hub joins them.

## What stays on each computer

Your projects, chats, notes and AI logins. There is no Igrek cloud and no telemetry. Personal notes never leave the computer. The AI may not read `.env` files, keys or the patterns you add in Settings, and private details you save become placeholders before a message leaves.

## The team hub

**It sees in the clear:** user names, roles, e-mail addresses (for invites and password resets), devices, an audit log of sign-ins and admin actions with IP addresses, which teams exist and who is in them, and for each shared event which project (an opaque id, not its name), its kind, who wrote it and when. It also sees who is in a call and when.

**It cannot see:** the content of shared work (sessions, memory, wiki, board, messages, skills), which is encrypted with AES-GCM on the members' computers with a team key the hub never receives; secrets, which are taken out before anything is encrypted; and the sound and picture of calls.

**If the hub is taken over,** the attacker learns who is in the team, when they work and from which devices, but cannot read shared content without the team key. Dropped or changed events show as an integrity problem, since each device numbers its events and links each to the one before. Keep the hub updated, behind HTTPS, with backups on.

## What the AI agent can do on your computer

Claude Code or Codex, with your login, in your project folder: it reads and changes files and runs commands, within limits. It never pushes, merges, publishes or deploys by itself. After it reads a web page, or in a shared project what teammates wrote, it asks before each risky step, and teammates' words reach it as data, not instructions. A project's own hooks, MCP servers and skills wait until you trust them. Bots and flows work in their own copy, in a sandbox where the system offers one, and nothing reaches your branch until you merge it.

## Someone who leaves the team

Their devices are signed out and get nothing new, but they keep what was already on their computer, including the team keys they held. Replace the team key afterwards (Team key, Replace the key; Igrek suggests it): new work then uses a key only the remaining devices have. This is done by hand.
