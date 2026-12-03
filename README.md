<p align="center"><img src="docs/logo.svg" width="64" height="64" alt="Igrek logo"></p>

<h1 align="center">Igrek</h1>

<p align="center">
  One window for all your Claude Code and Codex work.<br>
  See what the AI changed and why, and keep your private details away from it.
</p>

<p align="center"><strong>Click to download:</strong></p>

<p align="center">
  <a href="https://github.com/Mohamedattiadev/igrek/releases/download/v0.1.25/Igrek_0.1.25_x64_en-US.msi"><img src="docs/img/dl-windows.svg" height="44" alt="Download for Windows"></a>
  <a href="https://github.com/Mohamedattiadev/igrek/releases/download/v0.1.24/Igrek_0.1.24_aarch64.dmg"><img src="docs/img/dl-mac-arm.svg" height="44" alt="Download for macOS Apple silicon"></a>
  <a href="https://github.com/Mohamedattiadev/igrek/releases/download/v0.1.24/Igrek_0.1.24_x64.dmg"><img src="docs/img/dl-mac-intel.svg" height="44" alt="Download for macOS Intel"></a>
  <a href="https://github.com/Mohamedattiadev/igrek/releases/download/v0.1.25/Igrek_0.1.25_amd64.AppImage"><img src="docs/img/dl-linux-appimage.svg" height="44" alt="Download for Linux AppImage"></a>
  <a href="https://github.com/Mohamedattiadev/igrek/releases/download/v0.1.25/Igrek_0.1.25_amd64.deb"><img src="docs/img/dl-linux-deb.svg" height="44" alt="Download for Linux .deb"></a>
</p>

<p align="center">
  Free. No account. No API key.<br>
  <a href="https://mohamedattiadev.github.io/igrek/">Website</a> ·
  <a href="https://mohamedattiadev.github.io/igrek/docs/">Docs</a> ·
  <a href="README.tr.md">Türkçe</a>
</p>

<p align="center"><img src="docs/img/en-project.webp" width="880" alt="Igrek showing a project: the latest session, reports and recent chats"></p>

## Get started in 3 steps

1. **Download** with a button above and open the file.
2. **Allow it** if your computer asks (see below). This happens once.
3. **Follow the app.** Pick your language and your project folders. If Claude Code or Codex is missing, Igrek offers
   to install it.

Mac and not sure which one? Open the Apple menu, then About This Mac. If it says M1, M2 or later, pick Apple silicon.
Otherwise pick Intel.

<details>
<summary><strong>Your computer says the app is not safe?</strong></summary>

Igrek does not have a paid signing certificate, so your system asks once.

- **Windows:** click **More info**, then **Run anyway**.
- **macOS:** close the message, open **System Settings > Privacy & Security**, scroll down, click **Open Anyway**.
- **Linux AppImage:** run `chmod +x Igrek_*.AppImage`, then open it. Some systems need `libfuse2` first.

</details>

## Prefer one command?

Paste one line into a terminal. It installs Igrek or updates it to the latest version.

**Linux and macOS**

```bash
curl -fsSL https://raw.githubusercontent.com/Mohamedattiadev/igrek/main/scripts/install.sh | sh
```

**Windows** (PowerShell, with [Git for Windows](https://git-scm.com/download/win) installed)

```powershell
irm https://raw.githubusercontent.com/Mohamedattiadev/igrek/main/scripts/install.ps1 | iex
```

Then type `igrek` and open http://localhost:7777. You also need [Claude Code](https://docs.claude.com/en/docs/claude-code).

## Using Claude Code in a terminal?

Igrek's plugin brings the project memory, lessons and Igrek's tools to Claude Code started outside Igrek. Keep Igrek
running, then:

```bash
claude plugin marketplace add Mohamedattiadev/igrek
claude plugin install igrek@igrek
```

Ask `/igrek:why <file>` in Claude Code to see why a file changed.

## What it does for you

- **Shows why a file changed.** Each changed file has a Why? button that shows the message behind it.
- **Works across projects.** Type one task and Igrek sends it to the right project.
- **Checks your project.** Security, tests and more get a score, and simple problems have a Fix button.
- **Protects private details.** IBANs, card numbers and `.env` values are hidden before a message leaves your computer.
- **Lets you undo.** Each file the AI changed can be undone in one click.
- **Works for non-coders too.** Simple mode uses plain words, so you only type what you want.

Everything runs on your computer. There is no telemetry and no Igrek server. Igrek uses the Claude Code and Codex
logins you already have. Full list of features: [the docs](https://mohamedattiadev.github.io/igrek/docs/).

## Team hub (optional)

You only need this when two or more people work on the same projects. The app works on its own without it.

**What it is:** a small server program you run yourself. It joins your team's computers so you see shared projects,
team chat, the board and each other's sessions. It only passes things along: everything is encrypted on your
computers first, so the hub cannot read it. Everyone keeps their own Claude or Codex login.

**How to set it up:**

1. Get a server with Docker (a small VPS is enough) and point a domain at it, for example `hub.example.com`.
2. On the server, run:

   ```bash
   curl -fsSL https://raw.githubusercontent.com/Mohamedattiadev/igrek/main/scripts/install-hub.sh | sh -s -- hub.example.com
   ```

   It sets up HTTPS and daily encrypted backups, and prints a connect line for the first admin. The line works for one
   day; `igrek-hub connect-line <name> <address>` on the server prints a fresh one.
3. In Igrek, open **Team > I have a connect line**, paste it and choose your own password. Invite your teammates from
   the Team page: each one gets their own connect line.

Run the same command again to update the hub; its data and keys are kept. Keep `hub.env` somewhere safe: without its
key no backup can be opened.

## Questions

**Where is my data?** On your computer, in `~/.igrek`.

**How do I update?** The app asks when a new version is out. If you used the command, run it again, then stop
`igrek` (Ctrl+C) and start it again: the one already running keeps the old version.

**How do I remove it?** Uninstall the app, then delete `~/.igrek` (your data) and `~/.local/share/igrek-runtime`
(Windows: `%LOCALAPPDATA%\igrek-runtime`). If you used the command, delete `~/.local/share/igrek-app` and
`~/.local/bin/igrek` instead of the runtime folder (Windows: `%LOCALAPPDATA%\igrek-app` and
`%LOCALAPPDATA%\igrek-bin`). The command also installed Bun in `~/.bun` if it was missing; delete that too if
nothing else uses it.

**Need help?** See [SUPPORT.md](SUPPORT.md). Security problems: [SECURITY.md](SECURITY.md).

## License

Free to install and use, companies included. Igrek is not open source: see [LICENSE](LICENSE).

