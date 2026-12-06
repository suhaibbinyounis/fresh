<div align="center">

# 🍃 fresh

### **One-command macOS package updater, cache cleaner & orphan-app sweeper.**

*Update every dev toolchain on your Mac, clear dead LaunchAgents and broken symlinks, and reclaim gigabytes of disk space—with zero background daemon and zero subscription.*

[[https://img.shields.io/badge/Version-2.2.2-a6e3a1.svg]](https://github.com/suhaibbinyounis/fresh/releases)
[[https://img.shields.io/badge/Platform-macOS-cdd6f4?logo=apple&logoColor=1e1e2e]](https://apple.com)
[[https://img.shields.io/badge/Apple_Silicon-M1_|_M2_|_M3_|_M4-fab387?logo=apple&logoColor=1e1e2e]](https://apple.com)
[[https://img.shields.io/badge/Pure-Zsh-f38ba8?logo=zsh&logoColor=1e1e2e]](https://www.zsh.org/)
[[https://img.shields.io/badge/Theme-Catppuccin_Mocha-cba6f7]](https://github.com/catppuccin/catppuccin)
[[https://img.shields.io/badge/License-MIT-89b4fa.svg]](LICENSE)

[Quick Start](#-quick-start) · [Preview](#%EF%B8%8F-preview) · [What It Does](#-supported-ecosystems--cleanups) · [Deep macOS Cleanup](#-deep-macos-cleanup---deep) · [CLI & Config](#-cli-reference) · [Autostart](#-background-autostart)

</div>

---

## Why `fresh`?

Most Mac maintenance tools are either bloated paid GUI apps or brittle one-off shell aliases. `fresh` is a single, transparent Zsh script built for macOS developers and power users:

- **Zero bloat, zero daemon:** Not an Electron app, not a menu-bar process—0% CPU and 0 MB RAM when idle.
- **Autodetects your stack:** Runs only what's installed on your `PATH` (Homebrew, Node, Python, Rust, Go, Java, PHP, Docker, Podman, Mac App Store).
- **Real macOS hygiene:** Unloads and trashes zombie `LaunchAgents` left by deleted apps, removes broken symlinks, prunes old crash logs, resets QuickLook cache, and clears unavailable Xcode simulators.
- **Safe by design:** Ships with `--dry-run`, respects Python PEP 668 externally-managed environments, skips stopped Docker/Podman VMs, ignores unplugged `/Volumes` drives, and moves orphaned app remnants & old installers to **Trash** (never permanent deletion) so anything can be recovered.
- **Polished terminal UI & native toasts:** Catppuccin Mocha gradient output, live per-task timers, alignment-proof summary cards, and native macOS notifications (with `terminal-notifier` support).

---

## ⚡ Quick Start

### Homebrew (Recommended)

```zsh
brew install suhaibbinyounis/tap/fresh
```

### 1-Line Quick Install

```bash
curl -fsSL [https://raw.githubusercontent.com/suhaibbinyounis/fresh/main/install.sh](https://raw.githubusercontent.com/suhaibbinyounis/fresh/main/install.sh) | bash
```

<details>
<summary><b>Manual Install via Git Clone</b></summary>

```bash
git clone [https://github.com/suhaibbinyounis/fresh.git](https://github.com/suhaibbinyounis/fresh.git) ~/Projects/fresh
cd ~/Projects/fresh && ./install.sh
```

The installer links both `fresh` and `sysupdate` into `~/.local/bin`. Make sure `~/.local/bin` is on your `PATH` (for zsh, add this to `~/.zprofile`):

```zsh
export PATH="$HOME/.local/bin:$PATH"
```

</details>

### First Run

```zsh
# Preview everything fresh would run without changing a file
fresh --dry-run

# Run standard maintenance + safe macOS hygiene
fresh

# Run maintenance + deep macOS orphan, installer & snapshot cleanup
fresh --deep
```

---

## 🖥️ Preview

```text
    ____               __  
   / __/______  _____/ /_ 
  / /_/ ___/ _ \/ ___/ __ \ 
 / __/ /  /  __(__  ) / / /
/_/ /_/   \___/____/_/ /_/ 
macOS Package & System Optimizer v2.2.2 [deep]
──────────────────────────────────────────────────────

▸ Homebrew
  ✔ 🍺 Homebrew: Updating formulae & casks 3s
  ✔ 📦 Homebrew: Upgrading packages 11s
  ✔ 🧹 Homebrew: Removing orphaned dependencies 1s
  ✔ 💾 Homebrew: Purging old bottles & caches 2s

▸ Security & Certificates
  ✔ 🔒 Security: Rehashing installed Homebrew OpenSSL certificates 1s
  ✔ 🔒 Security: Updating Python certifi bundle 1s

▸ Language Toolchains
  ✔ ⚡ NPM: Updating package manager 3s
  ✔ ⚡ NPM: Updating global packages 9s
  ✔ 🐍 Python: Upgrading pip 1s
  ✔ 🦀 Rust: Updating toolchains via rustup 3s

▸ Caches & macOS Hygiene
  ✔ 🧹 System: Clearing developer & app caches 2s
  ✔ 👻 macOS: Removing orphaned LaunchAgents 1s
  ✔ 🔗 macOS: Removing broken symlinks 0s
  ✔ 🧾 macOS: Pruning old crash & diagnostic logs 0s
  ✔ 🖼️ macOS: Clearing QuickLook cache & unavailable simulators 1s

▸ Deep Cleanup
  ✔ 🧽 macOS Deep: Moving orphaned app remnants to Trash 4s
  ✔ 💿 macOS Deep: Moving old Downloads installers (.dmg/.pkg) to Trash 1s
  ✔ ⏳ macOS Deep: Thinning purgeable Time Machine local snapshots 1s

╭─ ✨ Maintenance Complete ───────────────────────────
│  Duration     45s
│  Free Space   +3.12 GB
│  Tasks        18 passed
│
│  🍺 Homebrew · Maintenance attempted
│  🔒 CA Trust · Maintenance attempted
│  ⚡ NPM Global · Maintenance attempted
│  🐍 Python / Pip · Maintenance attempted
│  🦀 Rust / Rustup · Update attempted
│  🧹 System Caches · Cleanup attempted
│  👻 macOS Hygiene · Cleanup attempted
│  🧽 macOS Deep Clean · Cleanup attempted
╰─────────────────────────────────────────────────────
```

---

## 🧰 Supported Ecosystems & Cleanups

`fresh` inspects your current `PATH` and only runs tasks for tools that exist. Failed tasks are isolated, summarized at the end, and logged to `~/Library/Logs/fresh/fresh.log`.

| Category | Tools / Targets | Actions Performed |
| :--- | :--- | :--- |
| **🍺 Homebrew** | `brew` | `brew update`, `brew upgrade`, `brew autoremove`, and (unless `--skip-cache`) `brew cleanup --prune=all -s` + cache purge |
| **🔒 Security & TLS** | Homebrew OpenSSL, `pip3` | Rehashes installed Homebrew OpenSSL cert directories (`openssl@3`/`@4`) and updates `certifi` in active pip environments |
| **⚡ JavaScript / TypeScript** | `npm`, `pnpm`, `yarn`, `bun`, `deno` | Updates `npm`/`pnpm` globals, Yarn Classic globals, Bun & Deno runtimes; cleans/prunes caches unless `--skip-cache` |
| **🐍 Python** | `pip3`, `pipx`, `uv`, `conda` | Upgrades `pip` & outdated packages (automatically skipped on PEP 668 externally-managed environments), runs `pipx upgrade-all`, and cleans `pip`/`uv`/`conda` caches |
| **🦀 Rust** | `rustup`, `cargo` | Runs `rustup update` and optionally cleans Cargo registry download & git checkout caches |
| **🐹 Go** | `go` | Runs `go clean -cache -modcache -testcache` (unless `--skip-cache`) |
| **☕ Java / JVM** | `sdkman`, `gradle` | Non-interactive `sdk selfupdate force` & `sdk upgrade`; removes Gradle transform and journal caches |
| **🐘 PHP** | `composer` | Updates global Composer packages and clears Composer cache |
| **🐳 Containers** | `docker`, `podman` | Prunes dangling images (and Docker build cache) only when the daemon/machine is running—stopped containers and volumes are untouched |
| **🍎 Apple / macOS** | `mas`, `softwareupdate` | Upgrades Mac App Store apps (`mas`) and optionally installs recommended macOS updates (`--macos` / `-m`) |
| **🧹 Developer Caches** | Xcode, Wrangler, `.DS_Store`, `~/.cache` | Clears Xcode `DerivedData`, Wrangler temp files, and `.DS_Store` files in `~/Projects` / `~/projects`; `~/.cache` is opt-in (`--clean-xdg-cache`) |
| **👻 macOS Hygiene** | LaunchAgents, symlinks, logs, QuickLook, Simulators | Unloads & trashes orphaned `~/Library/LaunchAgents/*.plist` entries, removes broken symlinks (`~/.local/bin`, `~/Applications`, `~/Desktop`), prunes old crash/diagnostic logs, resets QuickLook cache, and deletes unavailable Xcode simulators |
| **🧽 Deep Cleanup (`--deep`)** | App remnants, installers, APFS snapshots | Moves uninstalled app remnants and 30+ day old `.dmg`/`.pkg` installers in `~/Downloads` to Trash, and thins purgeable Time Machine local snapshots |

---

## 🧽 Deep macOS Cleanup (`--deep`)

Dragging an app to Trash on macOS often leaves behind caches, preferences, saved state, and background `LaunchAgents`. `fresh` handles this in two tiers:

1. **Every run (safe hygiene):**
   - Scans `~/Library/LaunchAgents/*.plist` via macOS's native `PlistBuddy`. If a helper's target binary no longer exists on disk (ignoring system binaries and `/Volumes`), `fresh` unloads it via `launchctl bootout` and moves the dead plist to Trash.
   - Removes broken symlinks in `~/.local/bin`, `~/Applications`, and `~/Desktop`.
   - Prunes old crash reports (`DiagnosticReports`, 14+ days) and user logs (30+ days, preserving `fresh` logs), resets QuickLook cache, and removes unavailable Xcode simulators.

2. **Opt-in deep sweep (`fresh --deep` or `fresh --orphans`):**
   - Builds a live inventory of installed apps from `/Applications`, `/System/Applications`, `/System/Library/CoreServices`, `~/Applications`, Spotlight (`mdfind`), and currently running apps (`lsappinfo`).
   - Checks reverse-DNS bundle IDs across `~/Library/{Caches,Saved Application State,HTTPStorages,Preferences,Application Support,Containers}` and moves orphaned remnants to `~/.Trash` (recoverable—only emptied if you also pass `--trash`).
   - Moves `.dmg` and `.pkg` installers in `~/Downloads` older than 30 days to `~/.Trash`.
   - Thins purgeable local Time Machine APFS snapshots (`tmutil thinlocalsnapshots`).

> **Tip:** macOS protects `~/Library/Containers` with TCC. If you want `--deep` to clean orphaned app containers as well, grant **Full Disk Access** to your terminal in *System Settings → Privacy & Security → Full Disk Access*. Otherwise, `fresh` skips protected containers cleanly without failing.

---

## 💻 CLI Reference

```zsh
# Core usage
fresh                       # Standard maintenance + safe macOS hygiene
fresh --deep                # Include deep orphan, installer & snapshot cleanup (alias: --orphans)
fresh --dry-run             # Preview all planned tasks without modifying anything (alias: -n)
fresh --verbose             # Stream full command output instead of spinners (alias: -v)
fresh --macos               # Also install recommended macOS software updates (alias: -m)
fresh --trash               # Empty macOS user Trash at the end of the run (alias: -t)

# Autostart
fresh --enable-autostart    # Install & load hourly LaunchAgent (3h cooldown, battery-aware)
fresh --disable-autostart   # Unload & remove LaunchAgent

# Granular skips & cache controls
fresh --skip-brew           # Skip Homebrew
fresh --skip-node           # Skip npm, pnpm, yarn, bun, deno
fresh --skip-python         # Skip pip3, pipx, uv, conda
fresh --skip-rust           # Skip rustup & cargo
fresh --skip-go             # Skip Go caches
fresh --skip-java           # Skip SDKMAN & Gradle
fresh --skip-php            # Skip Composer
fresh --skip-mas            # Skip Mac App Store
fresh --skip-containers     # Skip Docker & Podman
fresh --skip-docker         # Skip Docker only
fresh --skip-cache          # Skip cache pruning (Trash is controlled separately)
fresh --skip-macos-cleanup  # Skip macOS hygiene tasks
fresh --clean-xdg-cache     # Opt in to clearing files under ~/.cache
fresh --no-clean-xdg-cache  # Keep ~/.cache intact for this run

# Miscellaneous
fresh --ignore-config       # Ignore ~/.config/fresh/config for this run
fresh --no-notify           # Suppress macOS desktop toast notification
fresh --version             # Print version (alias: -V)
fresh --help                # Print full help (alias: -h)
```

### Persistent Config (`~/.config/fresh/config`)

Save your preferred defaults once—CLI flags always override config values, and `#` comments (full-line or inline) are supported:

```ini
# Supported keys (true | false):
# skip_brew, skip_node, skip_python, skip_rust, skip_go, skip_java,
# skip_php, skip_mas, skip_macos_cleanup, skip_cache, skip_containers,
# skip_docker, clean_xdg_cache, deep_clean

skip_docker=true        # Keep Docker build cache intact
deep_clean=false        # Run --deep manually when desired
clean_xdg_cache=false
```

---

## 🔋 Background Autostart

Enable hands-free maintenance with `fresh --enable-autostart`:

- **Not a daemon:** Uses a native macOS `LaunchAgent` (`com.suhaib.fresh.plist`) that runs hourly, finishes, and exits completely.
- **Captures your `PATH`:** Embeds your active shell `PATH` plus Homebrew and `~/.local/bin` into the plist so scheduled runs actually find your tools.
- **Fast guards, zero wasted battery:** Checks the **3-hour cooldown** and **25% battery threshold** first (exiting in milliseconds if skipped without touching `fresh.log`), then verifies internet connectivity before running.
- **Low-priority execution:** Configured with `ProcessType: Background`, `LowPriorityIO`, and `Nice: 15` so foreground apps always stay responsive.
- **Better notifications:** Sends a native macOS toast with task count, duration, and space freed—and automatically uses `terminal-notifier` if installed (grouped so toasts don't stack, and clickable to open `fresh.log` on failure).

---

## ❓ FAQ

<details>
<summary><b>Does <code>fresh</code> require <code>sudo</code>?</b></summary>

No. Standard runs and `--deep` never invoke `sudo`. Only `--macos` calls Apple's `softwareupdate`, which may prompt for administrator or Apple silicon volume-owner credentials.
</details>

<details>
<summary><b>Is <code>--deep</code> safe? What if it removes something I need?</b></summary>

Every orphaned LaunchAgent, orphaned app remnant, and old installer touched by `fresh` is moved to `~/.Trash` with collision-safe naming—not permanently deleted—unless you explicitly combine it with `--trash`. You can always drag anything back from Trash.
</details>

<details>
<summary><b>How do I update or uninstall <code>fresh</code>?</b></summary>

**Update:**
```zsh
# Homebrew
brew upgrade fresh

# Git / curl install
cd ~/Projects/fresh && git pull
```

**Uninstall:**
```zsh
# Homebrew
fresh --disable-autostart
brew uninstall fresh

# Git / curl install
fresh --disable-autostart
rm -f ~/.local/bin/fresh ~/.local/bin/sysupdate
rm -rf ~/Projects/fresh
```
</details>

---

## 🤝 Contributing

Bug reports, new macOS cleanup ideas, and PRs are always welcome:
- Open an [Issue](https://github.com/suhaibbinyounis/fresh/issues) for bugs or feature requests.
- Submit a [Pull Request](https://github.com/suhaibbinyounis/fresh/pulls) to add an ecosystem or cleanup task.

If `fresh` kept your Mac clean or saved you gigabytes of disk space, a ⭐ on GitHub helps others discover it!

---

## 📄 License

Distributed under the **MIT License**. See [LICENSE](LICENSE) for details.
