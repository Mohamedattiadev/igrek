# Install

## The desktop app

Download the package for your computer from the [latest release](https://github.com/Mohamedattiadev/igrek/releases/latest): `.msi` for Windows, `.dmg` for macOS (`aarch64` for Apple silicon, `x64` for Intel), an `AppImage` or `.deb` for Linux. Each is about 17 MB (the AppImage carries its own WebKit and is larger).

> On its first start the app downloads Bun, which runs Igrek's server: Bun's official release (about 35 MB), checked against Bun's published SHA-256, once. The loading page shows how far it is. This needs the internet the first time only.

The packages are not signed with a paid certificate, so the system asks once:

- **Windows:** "Windows protected your PC". Click *More info*, then *Run anyway*.
- **macOS:** "Igrek cannot be opened". Close it, open System Settings, Privacy & Security, scroll down and click *Open Anyway*.
- **Linux (AppImage):** make it executable (`chmod +x Igrek_*.AppImage`), then open it. Some systems need `libfuse2` first.

Claude Code or Codex is not inside: on the first start Igrek checks for them and installs one in a click if you like. Sign in to it once.

## From a terminal

Linux and macOS:

```
curl -fsSL https://raw.githubusercontent.com/Mohamedattiadev/igrek/main/scripts/install.sh | sh
```

Windows (PowerShell). Install Git for Windows first; Claude Code uses its bash.

```
irm https://raw.githubusercontent.com/Mohamedattiadev/igrek/main/scripts/install.ps1 | iex
```

Then start it with `igrek` and open `http://localhost:7777`. Running the install command again updates it.
