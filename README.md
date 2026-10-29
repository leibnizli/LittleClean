# LittleClean

[Official Website](https://arayofsunshine.dev/littleclean) | [中文文档](README_zh.md) | English

LittleClean is a powerful and intelligent macOS cleaner and developer tool manager. It helps you reclaim valuable disk space by completely uninstalling unwanted applications and safely removing caches, logs, and leftovers, while also providing deep visibility into installed development tools and environments.

<img width="336" alt="Image" src="https://github.com/user-attachments/assets/4eb9d387-71de-4ddc-bf1e-fbeb42739c92" />
<img width="336" alt="Image" src="https://github.com/user-attachments/assets/29ff0c9b-5e2d-4d20-95d8-216b209e93a7" />
<img width="336" alt="Image" src="https://github.com/user-attachments/assets/d57b6f01-12bd-476a-aee9-b41b514e1796" />

## Installation

You can download the latest pre-compiled version from the [Official Website](https://arayofsunshine.dev/littleclean) or the [Releases](https://github.com/leibnizli/LittleClean/releases) page. (Requires macOS 14 or later)

Alternatively, you can clone the repository and build via Xcode.

## Features

### Uninstall Apps
Easily and completely remove unwanted applications along with their associated caches, preferences, containers, launch agents, and other leftovers. Items are moved to Trash so you can recover them if needed. Running apps are quit before uninstall. Homebrew Cask and Setapp apps are labeled in the list. For installers that keep resources outside the bundle (such as Adobe product folders with Plug-ins and Presets), the dedicated product folder is removed together with the app. LittleClean itself and protected system apps cannot be uninstalled.

You can also uninstall from Finder without opening the LittleClean window:
1. Launch LittleClean once so macOS can register its system service.
2. In Finder, select one or more `.app` bundles.
3. Choose **Services → Uninstall with LittleClean** from the context menu (or the Finder **Services** menu).
4. Review the confirmation dialog: the app bundle and related items are listed, and you can uncheck leftovers you want to keep. The `.app` itself cannot be unchecked.
5. Confirm to move the selected items to Trash. On success, no extra dialog is shown; failures still report an error.

### Safe Cleanup
LittleClean categorizes and safely cleans up unnecessary files occupying your disk. Select items and click **Clean**, or use the context menu to clean a single entry:
- **System Trash & Logs:** Empty the trash bin and clear system logs.
- **System Diagnostic Logs:** Optionally clear TTL diagnostic logs using macOS's built-in log tool after administrator authentication. This separate entry is unchecked by default and measures the total usage of `/private/var/db/diagnostics`. Only TTL records are cleaned, so the total usage is not a promise of reclaimable space and other logs remain. Historical records cannot be restored; new logs will continue to be generated. After cleanup, LittleClean shows the measured before/after usage and reduction, and refreshes disk space without a full rescan. The diagnostics directories themselves are kept.
- **Chrome Cache:** Clear regenerable Chrome caches under `~/Library/Application Support/Google/Chrome` (GPU, shaders, and Service Worker caches). HTTP cache in `~/Library/Caches` is already covered by App Caches.
- **Saved App State:** Remove saved application states for a fresh start.
- **Uninstalled App Leftovers:** Intelligently detect and remove leftovers in `~/Library/Application Support` for applications that have been uninstalled, plus orphaned installer product folders under `/Applications` whose app bundle is gone.
- **Container Leftovers:** Detect and remove orphaned app containers under `~/Library/Containers`.
- **Extension Leftovers:** Detect orphaned App Extension scripts, Internet Plug-Ins, Services, login items whose program is gone, and System Extensions whose host app is gone. Safari’s own data is not scanned.
- **Xcode Cleanup:** Clear DerivedData, iOS Simulator caches, and automatically remove unavailable simulators.
- **Home Directory Tool Caches:** Clear `~/Library/Caches` and known developer tool caches in your home directory (for example npm, pnpm, Yarn, Bun, Deno, Gradle, Maven, and Cargo), while keeping the folders themselves.

### Deep Analysis
Read-only mode for complete visibility into development environments and disk usage. Nothing in this mode can be deleted:
- **Xcode Archives & Simulators:** Inspect Xcode Archives and simulator devices grouped by runtime version.
- **Homebrew & MacPorts:** Track Homebrew Formulae/Casks and MacPorts ports (plus MacPorts distfiles and build caches) in Installed Tools.
- **Node.js:** Exhaustively scans for Node.js installations across all major version managers (`nvm`, `fnm`, `volta`, `asdf`, `nodenv`, `n`, Homebrew, `/usr/local`, and active PATH) to find global packages.
- **Global Package Managers:** View global packages and their sizes for Python (`pip`), `npm`, `pnpm`, `Yarn`, `Cargo` (Rust), Ruby Gems, and Go.
- **Other PATH Tools:** List additional non-system binaries found on your PATH.
- **Home Directory Overview:** Enumerate non-system items under `~`. `~/.cache` (tool and ML model caches), `~/.pyenv` (Python versions and their pip packages), Python venv roots (`~/.virtualenvs` and similar), conda installs (`~/miniconda3` and similar), and `~/.local` (Pipx and uv tools) are expandable inline.

### Search, Navigation & More
- **Real-time Search:** Instantly filter through thousands of caches, tools, and leftovers.
- **Sortable Table:** Sort by path or size; default is largest first.
- **Reveal in Finder:** Open the exact directory or application bundle in Finder with a single click.
- **Visual Storage Indicator:** A disk usage pie chart showing used vs. free space at a glance.
- **Full Disk Access:** Detects missing Full Disk Access and can open System Settings when needed for deeper scans and cleanup.
- **Touch ID:** Optional. Enable it in LittleClean → Settings to use Touch ID instead of an administrator password for protected files.
- **Update Check:** Notices when a newer release is available on GitHub.
- **Bilingual UI:** English and Simplified Chinese.

### Use Touch ID instead of a password
macOS only shows a password field in the system administrator dialog for third-party apps. LittleClean can use a background helper so you authenticate with **Touch ID**, with password as a fallback. The helper is off by default and is registered only if you turn it on.

1. Open **LittleClean → Settings** (⌘,).
2. Enable **Use Touch ID for protected files**.
3. If macOS asks you to allow a background item, open **System Settings → General → Login Items & Extensions** and allow LittleClean.
4. Uninstall an app in `/Applications`, or clean a file you don’t have permission to remove. Use **Touch ID**, or choose **Use Password**.
5. If the setting is off, or the helper is not allowed yet, LittleClean still uses the administrator password dialog.

Turn the setting off to unregister the helper. Macs without Touch ID, or with Touch ID turned off, go straight to the password option. Scanning and Deep Analysis never ask for authentication.

## License
MIT
