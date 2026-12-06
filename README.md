<div align="center">

# 🍃 fresh

### **The Modern, Multi-Ecosystem Package Updater & Disk Optimizer for macOS**

*One command to maintain supported package managers, clean selected caches, and report the net free-space change.*

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)
[![Platform: macOS](https://img.shields.io/badge/Platform-macOS-white?logo=apple&logoColor=black)](https://apple.com)
[![Apple Silicon: Optimized](https://img.shields.io/badge/Apple_Silicon-M1_|_M2_|_M3_|_M4-orange?logo=apple)](https://apple.com)
[![Shell: Zsh](https://img.shields.io/badge/Shell-Zsh-f38ba8?logo=zsh&logoColor=white)](https://www.zsh.org/)
[![Theme: Catppuccin](https://img.shields.io/badge/Theme-Catppuccin_Mocha-cba6f7?logo=catppuccin&logoColor=white)](https://github.com/catppuccin/catppuccin)

```text
    ____               __  
   / __/______  _____/ /_ 
  / /_/ ___/ _ \/ ___/ __ \
 / __/ /  /  __(__  ) / / /
/_/ /_/   \___/____/_/ /_/ 

All-in-One macOS Package & Space Optimizer
```

</div>

---

## ✨ Highlights

- 🚀 **Tool Detection:** Detects supported tools in your current `PATH` and runs their documented update or cache-cleaning actions.
- 🔒 **TLS Maintenance:** Updates Homebrew CA certificates during `brew upgrade`, rehashes available Homebrew OpenSSL certificate directories, and updates `certifi` through the active `pip3`.
- 🔋 **Background Scheduling:** The optional LaunchAgent uses macOS background scheduling and low-priority I/O. macOS chooses CPU core placement; E-core use is possible but not guaranteed. Automated runs skip when battery is below 25%.
- 🤖 **Scheduled Startup Maintenance:** The LaunchAgent is loaded at login and checks hourly; the first maintenance check occurs within an hour. If internet is unavailable, it retries on the next hourly check. Maintenance runs are separated by a 3-hour cooldown.
- 🎨 **Terminal UI:** Animated spinners run in an interactive terminal. Background runs write task output to `~/Library/Logs/fresh/`.

---

## ⚡ Quick Start & Installation

### Option 1: Install via Homebrew (Recommended)
Install directly using Homebrew:

```zsh
brew install suhaibbinyounis/tap/fresh
```

---

### Option 2: 1-Line Quick Install (curl)
Open your terminal and paste:

```bash
curl -fsSL https://raw.githubusercontent.com/suhaibbinyounis/fresh/main/install.sh | bash
```

<details>
<summary><b>Option 3: Manual Install via Git Clone</b></summary>

```bash
# Clone the repository
git clone https://github.com/suhaibbinyounis/fresh.git ~/projects/fresh

# Run installer (creates symlinks in ~/.local/bin)
cd ~/projects/fresh && ./install.sh
```

Ensure `~/.local/bin` is in your `$PATH` for interactive use:
```zsh
export PATH="$HOME/.local/bin:$PATH"
```
For zsh, put this in `~/.zprofile` so login shells also receive it.
</details>

---

## 🖥️ Terminal Experience

```text
    ____               __  
   / __/______  _____/ /_ 
  / /_/ ___/ _ \/ ___/ __ \
 / __/ /  /  __(__  ) / / /
/_/ /_/   \___/____/_/ /_/ 
macOS Package & System Optimizer v2.2.2 [deep]
──────────────────────────────────────────────────────

▸ Packages & Toolchains
  ✔ 🍺 Homebrew: Updating formulae & casks 3s
  ✔ 📦 Homebrew: Upgrading packages 11s
  ✔ 🧹 Homebrew: Removing orphaned dependencies 1s
  ✔ 💾 Homebrew: Purging old bottles & caches 2s
  ✔ ⚡ NPM: Updating package manager 2s
  ✔ 🐍 Python: Upgrading pip 1s
  ✔ 🦀 Rust: Updating toolchains via rustup 3s

▸ Caches & macOS Hygiene
  ✔ 🧹 System: Clearing developer & app caches 1s
  ✔ 👻 macOS: Removing orphaned LaunchAgents 1s
  ✔ 🔗 macOS: Removing broken symlinks 0s

▸ Deep Cleanup
  ✔ 🧽 macOS Deep: Moving orphaned app remnants to Trash 2s
  ✔ 💿 macOS Deep: Moving old Downloads installers (.dmg/.pkg) to Trash 1s

╭─ ✨ Maintenance Complete ───────────────────────────
│  Duration     28s
│  Free Space   +3.12 GB
│  Tasks        12 passed
│
│  🍺 Homebrew · Maintenance attempted
│  ⚡ NPM Global · Maintenance attempted
│  🐍 Python / Pip · Maintenance attempted
│  🦀 Rust / Rustup · Update attempted
│  👻 macOS Hygiene · Cleanup attempted
│  🧽 macOS Deep Clean · Cleanup attempted
╰─────────────────────────────────────────────────────
```

---

## 🧰 Supported Ecosystems

`fresh` checks the tools available in the current `PATH`. Package updates use the active tool installation or environment; they do not update every environment on the machine. Failed tasks are listed in the summary and task log. The free-space figure is the net change during the run, not an attribution of space reclaimed by each task.

| Ecosystem | Detected Tools | Maintenance Actions Performed |
| :--- | :--- | :--- |
| **🔒 Security & TLS** | Homebrew OpenSSL, `pip3` | Rehashes existing OpenSSL cert directories under the active Homebrew prefix and upgrades `certifi` in the active pip environment (Homebrew `ca-certificates` is updated via `brew upgrade`) |
| **🍺 Homebrew** | `brew` | Formulae and casks upgraded, orphans removed, and (unless `--skip-cache`) old downloads and bottles removed |
| **⚡ JavaScript / TypeScript** | `npm`, `pnpm`, `yarn`, `bun`, `deno` | Updates npm/pnpm globals, Yarn Classic globals, Bun and Deno runtimes; cache cleanup is skipped with `--skip-cache`. Bun prunes old entries without removing its global store. |
| **🐍 Python** | `pip3`, `pipx`, `uv`, `conda` | Upgrades pip and outdated packages in the active pip environment (skipped when PEP 668 externally managed); upgrades pipx apps. uv and Conda actions clean caches only. |
| **☕ Java / JVM** | `sdkman`, `gradle` | Updates SDKMAN and installed candidates; removes Gradle transform and journal caches only |
| **🦀 Rust** | `rustup`, `cargo` | Updates Rust toolchains; optionally removes Cargo registry download and git checkout caches |
| **🐹 Go** | `go` | Optionally clears module, test, and build caches (`go clean -cache -modcache -testcache`) |
| **🐘 PHP** | `composer` | Updates global Composer packages and optionally clears Composer's cache |
| **🍎 Apple / macOS** | `softwareupdate`, `mas` | Optional macOS system updates (`-m`; may require administrator or volume-owner credentials) and Mac App Store app upgrades |
| **🐳 Containers** | `docker`, `podman` | Removes dangling images when the daemon/machine is running; Docker also prunes build cache. Stopped containers and volumes are preserved. Use `--skip-containers` or `--skip-docker` to skip. |
| **🧹 System & Developer** | Xcode, Wrangler, Trash | Clears Xcode `DerivedData`, Wrangler temp files, and `.DS_Store` files under `~/Projects` / `~/projects`; optionally clears `~/.cache` (opt-in via `--clean-xdg-cache`) and user Trash with `-t` |
| **👻 macOS Hygiene** | LaunchAgents, symlinks, logs, QuickLook, Simulators | Unloads & moves orphaned `~/Library/LaunchAgents/*.plist` entries to Trash, removes broken symlinks (`~/.local/bin`, `~/Applications`, `~/Desktop`), prunes old crash/diagnostic logs, resets QuickLook cache, and deletes unavailable Xcode simulators |
| **🧽 macOS Deep Clean (`--deep`)** | Orphaned app data, installers, APFS snapshots | Opt-in: moves reverse-DNS remnants of uninstalled apps and 30+ day old `.dmg`/`.pkg` installers in `~/Downloads` to Trash (recoverable), and thins purgeable Time Machine local snapshots |

---

## 💻 CLI Cheat Sheet

```zsh
# 🟢 Standard run
fresh

# 👀 Preview tasks without executing maintenance commands
fresh --dry-run
# or: fresh -n

# 🍎 Include macOS system software updates
fresh --macos
# or: fresh -m

# 🗑️ Include emptying macOS user Trash
fresh --trash
# or: fresh -t

# 🧽 Deep macOS cleanup (moves orphaned app data & old installers to Trash, thins snapshots)
fresh --deep
# or: fresh --orphans

# 🤖 Check hourly after login for internet access
fresh --enable-autostart

# 🛑 Disable automated background maintenance
fresh --disable-autostart

# 📺 Stream raw package manager output instead of animated spinners
fresh --verbose
# or: fresh -v

# 🧹 Opt in/out of clearing files directly under ~/.cache
fresh --clean-xdg-cache
fresh --no-clean-xdg-cache

# ⚡ Skip specific subsystems when in a rush
fresh --skip-brew
fresh --skip-node
fresh --skip-python
fresh --skip-rust
fresh --skip-go
fresh --skip-java
fresh --skip-php
fresh --skip-mas
fresh --skip-macos-cleanup
fresh --skip-cache
fresh --skip-containers
fresh --skip-docker

# ⚙️ Miscellaneous
fresh --ignore-config   # Ignore ~/.config/fresh/config for this run
fresh --no-notify       # Disable macOS desktop notification
fresh --version         # or: fresh -V
fresh --help            # or: fresh -h
```

`--skip-cache` skips cache pruning across package managers, developer tools, and containers. `--trash` is a separate explicit action and still runs if both flags are supplied.

### Configuration File

Persist default skip/cache preferences in `~/.config/fresh/config` (CLI flags override config values, and `--ignore-config` bypasses the file):

```ini
# Supported keys (true or false): skip_brew, skip_node, skip_python,
# skip_rust, skip_go, skip_java, skip_php, skip_mas, skip_macos_cleanup,
# skip_cache, skip_containers, skip_docker, clean_xdg_cache, deep_clean
skip_docker=true
clean_xdg_cache=false
deep_clean=false
```

---

## 🔋 Battery & Energy Architecture

`fresh` uses macOS background scheduling for the optional LaunchAgent:

1. **Zero Standing Footprint:** `fresh` is **not a daemon**. It runs once, finishes in seconds, and completely exits (0% CPU, 0 MB RAM when idle).
2. **Background Scheduling:** `ProcessType: Background` classifies the job for macOS resource management. Core placement remains an operating-system decision; E-core placement is not guaranteed.
3. **Throttled Disk I/O:** Configured with `LowPriorityIO` and `Nice: 15`, ensuring background tasks yield immediately to user applications.
4. **Low-Battery Safeguard:** If running on battery power below **25%**, automated maintenance skips that check.
5. **Hourly Retry and Cooldown:** The LaunchAgent checks hourly after login; the first check occurs within an hour. If internet is unavailable, it exits and tries again on the next hourly check. The 3-hour cooldown limits full maintenance runs.

---

## ❓ FAQ

#### Does `fresh` require `sudo` / admin privileges?
The normal maintenance run does not call `sudo`. The optional `--macos` action invokes Apple's `softwareupdate` command, which can require administrator or Apple silicon volume-owner credentials. Package managers may also report their own permission errors.

#### How do I update `fresh`?
For a Homebrew install, run:
```bash
brew upgrade fresh
```

For a repository install at the default path, pull the latest code:
```bash
cd ~/projects/fresh && git pull
```
If you cloned elsewhere, use that checkout directory. The `~/.local/bin` symlink points at the checkout, so pulled changes are immediately active.

#### How do I uninstall `fresh`?
For a Homebrew install:
```bash
brew uninstall fresh
```

For a repository or curl install at the default path, disable autostart if active, then remove the symlinks and clone:
```bash
fresh --disable-autostart
rm -f ~/.local/bin/fresh ~/.local/bin/sysupdate
rm -rf ~/projects/fresh
```

---

## 🤝 Contributing & Community

Contributions, suggestions, and feedback are welcome!
- Found a bug or want support for another package manager? Open an [Issue](https://github.com/suhaibbinyounis/fresh/issues).
- Want to contribute code? Submit a [Pull Request](https://github.com/suhaibbinyounis/fresh/pulls).

⭐ **If `fresh` saved you gigabytes of disk space, please consider giving it a star on GitHub!**

---

## 📄 License

Distributed under the **MIT License**. See [LICENSE](LICENSE) for details.
