# Update and remove

The desktop app looks for a new version when it opens and once a day, and installs it after you agree. From a terminal install, run the install command again, then stop `igrek` (Ctrl+C) and start it again: the one already running keeps the old version.

To remove Igrek, uninstall the app (or delete the AppImage), and delete its data in `~/.igrek` and its runtime in `~/.local/share/igrek-runtime` (Windows: `%LOCALAPPDATA%\igrek-runtime`). From a terminal install, delete `~/.local/share/igrek-app` and `~/.local/bin/igrek` instead of the runtime (Windows: `%LOCALAPPDATA%\igrek-app` and `%LOCALAPPDATA%\igrek-bin`). The command also installed Bun in `~/.bun` if it was missing; delete that too if nothing else uses it. Security issues: [SECURITY.md](https://github.com/Mohamedattiadev/igrek/blob/main/SECURITY.md).
