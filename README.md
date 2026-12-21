<div align="center">

# 🍿 POPCORN
### Dual-Mode Local Trailer Grabber for Radarr & Jellyfin

[![PowerShell](https://img.shields.io/badge/PowerShell-5.1%20%7C%207+-5391FE?style=for-the-badge&logo=powershell&logoColor=white)](https://learn.microsoft.com/en-us/powershell/)
[![Jellyfin](https://img.shields.io/badge/Jellyfin-12+-00A4DC?style=for-the-badge&logo=jellyfin&logoColor=white)](https://jellyfin.org/)
[![Radarr](https://img.shields.io/badge/Radarr-Custom%20Script-FFC230?style=for-the-badge&logo=radarr&logoColor=black)](https://radarr.video/)
[![yt-dlp](https://img.shields.io/badge/yt--dlp-No%20API%20Key-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://github.com/yt-dlp/yt-dlp)
[![Config](https://img.shields.io/badge/Config-.psd1-8B5CF6?style=for-the-badge)](#configuration-popcornconfigpsd1)

**Automated local trailer downloads using `yt-dlp` and `ffmpeg` — zero YouTube Data API key required.**  
Saved as pure ASCII for rock-solid Windows PowerShell 5.1 & PowerShell 7+ compatibility.

[Features](#-features) • [How It Works](#-how-it-works) • [Configuration](#-configuration-popcornconfigpsd1) • [Radarr Setup](#-radarr-setup--verification) • [CLI Parameters](#-cli-parameters) • [FAQ](#-faq)

</div>

---

## ✨ Features

| Feature | Description |
| :--- | :--- |
| **🔄 Dual-Mode Architecture** | Runs automatically as a **Radarr** *On Import / On Upgrade* hook, or manually as a standalone **Jellyfin** library scanner. |
| **🔑 Zero API Key Needed** | Searches via `yt-dlp ytsearch1:` with optional cookie support and `--remote-components ejs:github`. |
| **⚙️ External `.psd1` Config** | Keeps all settings, API keys, and `PathMaps` in `popcorn.config.psd1` with native `#` comments and single backslashes. |
| **⚡ Radarr `Test` Fast-Exit** | Immediately exits `0` on `radarr_eventtype=Test` before touching `yt-dlp`, `cls`, or browser cookies — no more spinning UI. |
| **🗺️ Smart Path Mapping** | Longest-prefix-first `PathMaps` translate server/container paths to local Windows drives automatically. |
| **🛡️ Cooldown & Throttling** | Configurable batch cooldown between actual downloads to prevent YouTube 403 / bot-check throttling. |
| **📊 Inline Progress & Logging** | Custom `ffmpeg` merge/remux progress bars powered by `ffprobe` + persistent `PopcornTrailer.log` in the script folder. |

---

## 🧠 How It Works

Popcorn automatically detects how it was launched and switches behavior:

### 1. Radarr Mode *(Automatic Hook)*
Triggered whenever Radarr sets `$env:radarr_eventtype` or `$env:radarr_movie_path`.
- **`Test` event:** Writes a confirmation line to `PopcornTrailer.log` and immediately exits `0`.
- **Cookie safety:** Skips `--cookies-from-browser` during Radarr hooks unless explicitly passed via CLI, preventing locked Firefox profile hangs in background sessions.
- **On Import / On Upgrade:** Translates `radarr_movie_path` via `PathMaps`, downloads the trailer, and saves it right next to the movie.

### 2. Jellyfin Scan Mode *(Manual / Scheduled)*
Default mode when run directly from PowerShell without Radarr environment variables.
- Connects to **Jellyfin 12+** using `Authorization: MediaBrowser Token="..."`.
- Auto-discovers movie folders from `/Library/VirtualFolders`.
- Skips movies that already have a local `*-trailer (year).mp4/mkv/webm/mov/avi` file (unless `-Force` is used).
- Sleeps `CooldownSeconds` between actual download attempts, then triggers `POST /Library/Refresh` when finished.

---

## 📁 Naming Convention

Trailers are saved in the same folder as the movie file so Jellyfin picks them up automatically:

```text
Movie  : S:\media\movies\Dune Part Two (2024)\Dune Part Two (2024).mkv
Trailer: S:\media\movies\Dune Part Two (2024)\dune part two-trailer (2024).mp4
```

---

## 📦 Prerequisites

- **Windows PowerShell 5.1** or **PowerShell 7+** (`pwsh.exe`)
- **[yt-dlp](https://github.com/yt-dlp/yt-dlp)** in `PATH` (falls back to `python -m yt_dlp` if missing)
- **[ffmpeg & ffprobe](https://ffmpeg.org/)** in `PATH` (optional, enables inline merge progress bars)
- A **Jellyfin API Key** *(only required for standalone Jellyfin library scan mode)*

---

## ⚙️ Configuration (`popcorn.config.psd1`)

Create `popcorn.config.psd1` in the **same directory** as `popcorn_2.ps1` (or `popcorn.ps1`):

```powershell
# ===========================================================================
# popcorn.config.psd1 - External configuration for Popcorn
# Keep this file in the same directory as popcorn_2.ps1 / popcorn.ps1.
# Single backslashes work natively in .psd1 strings, and # starts a comment.
# ===========================================================================
@{
    # Jellyfin connection settings
    JellyfinUrl               = "http://192.168.1.158:8096"
    ApiKey                    = "YOUR_JELLYFIN_API_KEY"  # Falls back to $env:JELLYFIN_API_KEY if empty

    # Leave empty @() to auto-grab ALL movie libraries from Jellyfin,
    # or list specific library names, e.g. @("Movies", "4K Movies").
    LibraryNames              = @("Movies")

    # Drive/folder path mapping: server path (left) => local path (right)
    PathMaps                  = @{
        "V:\media\movies" = "S:\media\movies"
        "J:\movies"       = "d:\movies"
        "x:\movies"       = "f:\movies"
    }

    # yt-dlp and ffmpeg settings
    YtDlpPath                 = "yt-dlp"
    PythonPath                = "python"
    FfmpegPath                = "ffmpeg"
    FfprobePath               = "ffprobe"
    DefaultCookiesPath        = ""         # Optional: "C:\.jellyscripts\cookies.txt"
    DefaultCookiesFromBrowser = "Firefox"  # Optional: "chrome", "firefox", "edge", "brave"
    MaxHeight                 = 1080
    TrailerFormat             = "mp4"
    CooldownSeconds           = 1367       # Wait between downloads in Jellyfin batch mode
    MaxCooldownSeconds        = 60         # Upper cap for bounded cooldown helpers
    UseRemoteEjs              = $true      # Adds --remote-components ejs:github

    # Behavior flags
    DefaultDryRun             = $false
    DefaultForce              = $false
    RefreshAfterDownload      = $true
    PageSize                  = 500
}
```

---

## 🚀 Radarr Setup & Verification

1. **Place both files together** in `C:\.jellyscripts\`:
   ```text
   C:\.jellyscripts\
   ├── popcorn.ps1            (renamed from popcorn_2.ps1 if desired)
   ├── popcorn.config.psd1
   └── PopcornTrailer.log     (created automatically)
   ```

2. **Configure Radarr** under `Settings` → `Connect` → `+` → `Custom Script`:
   - **Triggers:** `On Import` and `On Upgrade`
   - **Path:**
     ```text
     C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe
     ```
   - **Arguments:**
     ```text
     -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "C:\.jellyscripts\popcorn.ps1"
     ```

3. **Verify the `Test` event** in PowerShell before clicking **Test** in Radarr:
   ```powershell
   $env:radarr_eventtype = "Test"
   powershell.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "C:\.jellyscripts\popcorn.ps1"
   $LASTEXITCODE
   ```
   > Expected: exits with code `0` in under 2 seconds and logs `Mode: RADARR (Test) - connection test succeeded.` in `PopcornTrailer.log`.

4. **Click `Test` in Radarr** — you should immediately get a green checkmark.

---

## 💻 CLI Parameters

Override config file defaults directly from PowerShell:

| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `-ConfigPath` | `[string]` | `.\popcorn.config.psd1` | Path to a custom `.psd1` config file. |
| `-CookiesPath` | `[string]` | `""` | Path to a Netscape-format `cookies.txt` file for `yt-dlp`. |
| `-CookiesFromBrowser` | `[string]` | `""` | Browser name (`Firefox`, `chrome`, `edge`, `brave`). Overrides `CookiesPath`. |
| `-DryRun` | `[switch]` | `$false` | Preview which trailers would be downloaded without running `yt-dlp`. |
| `-Force` | `[switch]` | `$false` | Re-download trailers even if a matching `*-trailer*` file already exists. |

### Quick Usage Examples

```powershell
# Preview missing trailers in Jellyfin without downloading
.\popcorn.ps1 -DryRun

# Force re-download using a cookies.txt file
.\popcorn.ps1 -Force -CookiesPath "C:\.jellyscripts\cookies.txt"

# Use an alternate config file
.\popcorn.ps1 -ConfigPath "C:\.jellyscripts\4k.config.psd1"
```

---

## ❓ FAQ

<details>
<summary><strong>Why did Radarr's Test button used to spin forever?</strong></summary>
<br />
Calling a <code>.ps1</code> directly or failing to short-circuit <code>radarr_eventtype=Test</code> before library/cookie logic can hang Radarr's test request. Launching via <code>powershell.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -File ...</code> plus Popcorn's early fast-exit fixes it completely.
</details>

<details>
<summary><strong>Why use <code>.psd1</code> instead of <code>.json</code> for config?</strong></summary>
<br />
Standard JSON does not allow comments and requires double backslashes (<code>\\</code>) in Windows paths. PowerShell Data Files (<code>.psd1</code>) support native <code>#</code> comments, single-backslash paths, and safe loading via <code>Import-PowerShellDataFile</code> in both PowerShell 5.1 and 7+.
</details>

<details>
<summary><strong>Where is <code>PopcornTrailer.log</code> saved?</strong></summary>
<br />
Always in the exact same directory as the script (<code>$ScriptDir</code>), regardless of what working directory Radarr or Task Scheduler launches it from.
</details>

---

<div align="center">
  <sub>Built for self-hosted Jellyfin &amp; Radarr setups.</sub>
</div>
