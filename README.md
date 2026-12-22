&lt;div align=&quot;center&quot;&gt;

# Popcorn

**Dual-mode movie trailer grabber for Jellyfin 12+ and Radarr**

*Local-first PowerShell automation powered by `yt-dlp`, `FFmpeg`, and `Deno` — no YouTube Data API key required.*

&lt;p&gt;
  &lt;img src=&quot;https://img.shields.io/badge/PowerShell-5.1%20%7C%207%2B-5391FE?style=for-the-badge&amp;logo=powershell&amp;logoColor=white&quot; alt=&quot;PowerShell 5.1 | 7+&quot; /&gt;
  &lt;img src=&quot;https://img.shields.io/badge/Windows-10%20%7C%2011-0078D6?style=for-the-badge&amp;logo=windows&amp;logoColor=white&quot; alt=&quot;Windows 10 | 11&quot; /&gt;
  &lt;img src=&quot;https://img.shields.io/badge/Jellyfin-12%2B-AA5CC3?style=for-the-badge&amp;logo=jellyfin&amp;logoColor=white&quot; alt=&quot;Jellyfin 12+&quot; /&gt;
  &lt;img src=&quot;https://img.shields.io/badge/Radarr-Custom%20Script-FFC230?style=for-the-badge&amp;logo=radarr&amp;logoColor=black&quot; alt=&quot;Radarr Custom Script&quot; /&gt;
  &lt;img src=&quot;https://img.shields.io/badge/YouTube%20API-Not%20Required-2EA043?style=for-the-badge&quot; alt=&quot;No YouTube API Required&quot; /&gt;
&lt;/p&gt;

&lt;p&gt;
  &lt;a href=&quot;#features&quot;&gt;Features&lt;/a&gt; &amp;bull;
  &lt;a href=&quot;#quick-start&quot;&gt;Quick Start&lt;/a&gt; &amp;bull;
  &lt;a href=&quot;#how-it-works&quot;&gt;How It Works&lt;/a&gt; &amp;bull;
  &lt;a href=&quot;#configuration&quot;&gt;Configuration&lt;/a&gt; &amp;bull;
  &lt;a href=&quot;#usage&quot;&gt;Usage&lt;/a&gt; &amp;bull;
  &lt;a href=&quot;#radarr-setup&quot;&gt;Radarr Setup&lt;/a&gt; &amp;bull;
  &lt;a href=&quot;#troubleshooting&quot;&gt;Troubleshooting&lt;/a&gt;
&lt;/p&gt;

&lt;/div&gt;

---

## Features

| | Feature | Details |
| :---: | :--- | :--- |
| **1** | **Dual-Mode Execution** | Automatically detects Radarr hook events (`On Import`, `On Upgrade`, `Test`) or runs a full Jellyfin library scan when launched manually. |
| **2** | **Jellyfin 12+ Ready** | Uses `Authorization: MediaBrowser Token="..."` authentication and discovers movie folders directly from `/Library/VirtualFolders`. |
| **3** | **Cross-PC Path Mapping** | Translates mapped drive prefixes between your Jellyfin/Radarr host and the machine running `popcorn.ps1` via `PathMaps`. |
| **4** | **Live Progress Bars** | Displays inline download bars for `yt-dlp`, stream-copy merge/remux progress bars via `FFmpeg` + `ffprobe`, and batch cooldown countdowns. |
| **5** | **One-Command Prerequisites** | `req.ps1` installs or updates `yt-dlp`, `FFmpeg`/`ffprobe`, and `Deno` via `winget` or portable direct downloads with SHA-256 verification. |
| **6** | **Bot-Check Resilient** | Supports `--remote-components ejs:github`, `Deno` JS runtime, browser/file cookies, configurable cooldown throttling, and automatic fallback retries. |

---

## Repository Structure

```text
popcorn/
├── req.ps1          # Prerequisite installer & updater (yt-dlp, FFmpeg, ffprobe, Deno)
├── config.psd1      # External configuration (PowerShell data file — supports # comments & \ paths)
├── popcorn.ps1      # Main dual-mode trailer grabber
└── popcorn.log      # Generated automatically in the script directory on first run
```

> [!IMPORTANT]
> **Before committing to GitHub:** Never commit a real `ApiKey` inside `config.psd1`. Keep a sanitized template in version control (or leave `ApiKey = ""` and supply `$env:JELLYFIN_API_KEY`).

---

## How It Works

```mermaid
flowchart TD
    A["popcorn.ps1"] --> B{"Radarr env vars set?"}
    B -- "radarr_eventtype = Test" --> C["Log success & exit 0"]
    B -- "radarr_movie_path set" --> D["Radarr Hook Mode"]
    B -- "No Radarr vars" --> E["Jellyfin Scan Mode"]

    D --> F["Apply PathMaps & skip browser cookies"]
    F --> G["Download trailer via yt-dlp"]

    E --> H["Authenticate to Jellyfin 12+ API"]
    H --> I["Query VirtualFolders & paginated /Items"]
    I --> J["Skip folders with existing *-trailer* files"]
    J --> G

    G --> K["Merge/remux with FFmpeg (-c copy)"]
    K --> L["Save: title (year)-trailer.ext"]
    L --> M{"Batch scan & downloads > 0?"}
    M -- "Yes" --> N["Cooldown between items & POST /Library/Refresh"]
    M -- "No" --> O["Log summary to popcorn.log"]
```

---

## Quick Start

### 1. Install prerequisites

```powershell
.\req.ps1
```

`req.ps1` auto-detects `winget` vs. direct portable downloads into `.\bin` and verifies `yt-dlp.exe`, `ffmpeg.exe`, `ffprobe.exe`, and `deno.exe` on your `PATH`.

> [!NOTE]
> If `req.ps1` updates your User `PATH`, **close and reopen PowerShell** before running `popcorn.ps1`.

### 2. Configure `config.psd1`

Keep `config.psd1` in the same directory as `popcorn.ps1` and fill in your Jellyfin URL, API key, target libraries, and any drive mappings (see [Configuration](#configuration) below).

### 3. Preview with a dry run

```powershell
.\popcorn.ps1 -DryRun
```

### 4. Download missing trailers

```powershell
.\popcorn.ps1
```

---

## Configuration

`popcorn.ps1` loads `config.psd1` from its own folder using `Import-PowerShellDataFile` (override with `-ConfigPath`). Because it is a `.psd1` file, single backslashes (`S:\media\movies`) and `#` comments work natively on PowerShell 5.1+.

```powershell
@{
    # Jellyfin connection
    JellyfinUrl               = "http://localhost:8096"
    ApiKey                    = ""   # Falls back to $env:JELLYFIN_API_KEY, then prompt
    LibraryNames              = @("Movies")  # Use @() to auto-select all movie libraries

    # Optional path translation: Jellyfin/Radarr path (left) -> local path (right)
    PathMaps                  = @{
        "V:\media\movies" = "S:\media\movies"
    }

    # Tooling & download settings
    YtDlpPath                 = "yt-dlp"
    PythonPath                = "python"
    FfmpegPath                = "ffmpeg"
    FfprobePath               = "ffprobe"
    DefaultCookiesPath        = ""
    DefaultCookiesFromBrowser = "Firefox"
    MaxHeight                 = 1080
    TrailerFormat             = "mp4"
    CooldownSeconds           = 600
    MaxCooldownSeconds        = 60
    UseRemoteEjs              = $true

    # Behavior flags
    DefaultDryRun             = $false
    DefaultForce              = $false
    RefreshAfterDownload      = $true
    PageSize                  = 500
}
```

&lt;details&gt;
&lt;summary&gt;&lt;strong&gt;Full &lt;code&gt;config.psd1&lt;/code&gt; key reference&lt;/strong&gt;&lt;/summary&gt;

| Key | Default (if omitted) | Description |
| :--- | :--- | :--- |
| `JellyfinUrl` | `""` | Base URL of your Jellyfin server (e.g., `http://192.168.1.10:8096`). |
| `ApiKey` | `""` | Jellyfin API key (`Dashboard -> API Keys`). Falls back to `$env:JELLYFIN_API_KEY`, then prompts interactively in scan mode. |
| `LibraryNames` | `@()` | Specific Jellyfin library names to scan. Leave `@()` to scan all libraries marked `CollectionType = "movies"` (falls back to all libraries if none are marked). |
| `PathMaps` | `@{}` | Translates path prefixes seen by Jellyfin/Radarr (keys) to local paths on the script host (values). Longest matching prefix wins. |
| `YtDlpPath` | `"yt-dlp"` | Command name or full path to `yt-dlp.exe`. |
| `PythonPath` | `"python"` | Fallback runner (`python -m yt_dlp`) if `yt-dlp` is missing or raises `ModuleNotFoundError`. |
| `FfmpegPath` | `"ffmpeg"` | Command name or full path to `ffmpeg.exe`. Enables inline stream-copy merge/remux progress bars (`-movflags +faststart` for `.mp4`). |
| `FfprobePath` | `"ffprobe"` | Command name or full path to `ffprobe.exe` (auto-resolved next to `ffmpeg.exe`) for calculating merge progress percentage. |
| `DefaultCookiesPath` | `""` | Path to a Netscape-format `cookies.txt` file for `yt-dlp`. |
| `DefaultCookiesFromBrowser` | `""` | Browser name/profile for `--cookies-from-browser` (e.g., `Firefox`, `chrome`, `edge`, `brave`, or `chrome:Default`). **Ignored in Radarr mode** to prevent profile locks. |
| `MaxHeight` | `1080` | Maximum video height requested from `yt-dlp`. |
| `TrailerFormat` | `"mp4"` | Output container format (`mp4` or `mkv`). |
| `CooldownSeconds` | `1367` | Seconds to wait between downloads during Jellyfin batch scans (helps prevent YouTube throttling). |
| `MaxCooldownSeconds` | `60` | Upper cap used by the `Invoke-BoundedSleep` helper function (not applied to the batch scan countdown loop). |
| `UseRemoteEjs` | `$true` | Passes `--remote-components ejs:github` to `yt-dlp` for YouTube JavaScript challenges. |
| `DefaultDryRun` | `$false` | Enables dry-run mode by default (same as `-DryRun`). |
| `DefaultForce` | `$false` | Re-downloads even when a matching trailer already exists (same as `-Force`). |
| `RefreshAfterDownload` | `$true` | Triggers `POST /Library/Refresh` in Jellyfin after a batch scan downloads at least one trailer. |
| `PageSize` | `500` | Number of movie items requested per Jellyfin `/Items` API page. |

&lt;/details&gt;

---

## Usage

### `popcorn.ps1` — Trailer Grabber

```powershell
# Standard Jellyfin library scan using config.psd1
.\popcorn.ps1

# Dry run with an alternate config file
.\popcorn.ps1 -ConfigPath "D:\configs\4k.psd1" -DryRun

# Force re-download using an exported cookies.txt
.\popcorn.ps1 -CookiesPath "C:\tools\cookies.txt" -Force

# Override browser cookie source for this run
.\popcorn.ps1 -CookiesFromBrowser "chrome:Default"
```

&lt;details&gt;
&lt;summary&gt;&lt;strong&gt;&lt;code&gt;popcorn.ps1&lt;/code&gt; parameters&lt;/strong&gt;&lt;/summary&gt;

| Parameter | Type | Description |
| :--- | :--- | :--- |
| `-ConfigPath` | `string` | Path to a `.psd1` config file (defaults to `config.psd1` next to `popcorn.ps1`). |
| `-CookiesPath` | `string` | Path to a Netscape-format `cookies.txt` file (overrides `DefaultCookiesPath`). |
| `-CookiesFromBrowser` | `string` | Browser name/profile for `--cookies-from-browser` (takes precedence over `-CookiesPath`). |
| `-DryRun` | `switch` | Previews searches and output paths without running `yt-dlp`. |
| `-Force` | `switch` | Downloads a trailer even if a matching `*-trailer*` file already exists. |

&lt;/details&gt;

### `req.ps1` — Prerequisite Installer / Updater

```powershell
# Auto-detect method (Direct if bin\yt-dlp.exe exists, else Winget, else Direct)
.\req.ps1

# Portable install into a custom folder without editing User PATH
.\req.ps1 -InstallMethod Direct -ToolsDir "C:\tools\popcorn-bin" -SkipPathUpdate

# Install/upgrade yt-dlp nightly via winget and skip Deno
.\req.ps1 -InstallMethod Winget -YtDlpChannel nightly -SkipDeno

# Force fresh downloads in Direct mode
.\req.ps1 -InstallMethod Direct -Force
```

&lt;details&gt;
&lt;summary&gt;&lt;strong&gt;&lt;code&gt;req.ps1&lt;/code&gt; parameters&lt;/strong&gt;&lt;/summary&gt;

| Parameter | Allowed Values | Default | Description |
| :--- | :--- | :--- | :--- |
| `-InstallMethod` | `Auto`, `Direct`, `Winget` | `Auto` | Selects `winget` or direct portable downloads into `-ToolsDir`. |
| `-YtDlpChannel` | `stable`, `nightly` | `stable` | Chooses the `yt-dlp` release channel or `winget` package ID. |
| `-ToolsDir` | `string` | `.\bin` | Target directory for `Direct` portable downloads. |
| `-SkipDeno` | `switch` | off | Skips installing/updating `Deno`. |
| `-SkipPathUpdate` | `switch` | off | Skips permanently updating your Windows User `PATH` (still added for the current session). |
| `-Force` | `switch` | off | Forces fresh downloads instead of running self-updates/version checks. |

&lt;/details&gt;

> [!TIP]
> Direct downloads for `FFmpeg` and `Deno` require 64-bit Windows (`x64` or `ARM64`). `yt-dlp` and `FFmpeg` downloads are verified against upstream SHA-256 checksums.

---

## Radarr Setup

`popcorn.ps1` switches to **Radarr Hook Mode** automatically whenever `$env:radarr_eventtype` or `$env:radarr_movie_path` is present.

1. Open Radarr and go to **Settings &rarr; Connect &rarr; `+` &rarr; Custom Script**.
2. Set the following values:
   - **Name:** `Popcorn`
   - **Notification Triggers:** `On Import` and `On Upgrade`
   - **Path:** `powershell.exe`
   - **Arguments:** `-NoProfile -ExecutionPolicy Bypass -File "C:\path\to\popcorn.ps1"`
3. Click **Test** — `popcorn.ps1` exits immediately with code `0` on `radarr_eventtype = Test` without clearing the screen or calling `yt-dlp`.

> [!NOTE]
> Radarr mode automatically ignores `DefaultCookiesFromBrowser` to avoid browser profile locks under service hosts. To authenticate `yt-dlp` during Radarr imports, set `DefaultCookiesPath` to an exported Netscape `cookies.txt` file.

---

## Output & Logging

| Item | Pattern / Location |
| :--- | :--- |
| **Trailer filename** | `<lowercase title> (<year>)-trailer.<TrailerFormat>` *(omits `(<year>)` if unavailable)* |
| **Destination folder** | Same folder as the movie file |
| **Existing trailer detection** | Matches `-trailer(\s*\(\d{4}\))?\.(mp4|mkv|webm|mov|avi)$` |
| **Log file** | `popcorn.log` in the same directory as `popcorn.ps1` *(ASCII, append-only; write failures are non-fatal)* |

Invalid Windows filename characters (`\ / : * ? " < > |`) are automatically stripped from the trailer filename.

---

## Troubleshooting

| Symptom | Cause / Fix |
| :--- | :--- |
| `ModuleNotFoundError: No module named 'yt_dlp'` | `popcorn.ps1` retries once via `python -m yt_dlp`. For a clean permanent fix, run `.\req.ps1 -InstallMethod Direct` and remove or deprioritize any `Python*\Scripts\yt-dlp.exe` on `PATH`. |
| `Requested format is not available` | `popcorn.ps1` automatically retries once without the `--format` selector using `yt-dlp`'s default format matching. |
| YouTube `403` / bot-check sign-in prompt | Keep `UseRemoteEjs = $true`, install `Deno` via `req.ps1`, configure cookies (`DefaultCookiesFromBrowser` for scans or `DefaultCookiesPath` for Radarr), and increase `CooldownSeconds`. |
| `ffmpeg not found` warning | `popcorn.ps1` falls back to `yt-dlp`'s built-in merge without the custom FFmpeg progress bar. Run `.\req.ps1` and reopen PowerShell. |
| PowerShell execution policy blocked | Run with `powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\popcorn.ps1` (or `.\req.ps1`). |
| Jellyfin `401 Unauthorized` | Jellyfin 12+ requires `Authorization: MediaBrowser Token="..."`. Verify `ApiKey` in `config.psd1` (or `$env:JELLYFIN_API_KEY`) matches a valid key in **Dashboard &rarr; API Keys**. |

---

&lt;div align=&quot;center&quot;&gt;

*Built for clean, automated local media libraries.*

&lt;/div&gt;
