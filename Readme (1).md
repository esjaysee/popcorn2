# Invoke-PopcornTrailer

A dual-mode PowerShell trailer grabber for **Jellyfin 12+** and **Radarr** powered by `yt-dlp` and `ffmpeg` — no YouTube Data API key required.

It runs in two modes automatically:
- **Radarr Mode** (when `$env:radarr_movie_path` is set): downloads a trailer whenever Radarr imports or upgrades a movie.
- **Jellyfin Library Scan Mode** (when run manually): auto-discovers your `Movies` library directories from Jellyfin, checks for missing local trailers, and downloads them with a configurable cooldown.

## Features

- **Dual-mode automation** — single script for both Radarr `On Import`/`On Upgrade` hooks and standalone batch scans.
- **Jellyfin 12+ compatible** — uses `Authorization: MediaBrowser Token="..."` instead of the deprecated `X-Emby-Token` header.
- **Movies-only filtering** — auto-discovers movie folders from Jellyfin's `VirtualFolders` endpoint while excluding `BoxSet`/Collection items, non-`Movie` entries, and paths outside your movie library folders.
- **Live progress bars** — single-line in-place ASCII progress bars for Jellyfin fetching, mapped-drive folder checks, `yt-dlp` fragment downloads, and the between-movie cooldown.
- **Cookie support** — supports both `--cookies-from-browser` and Netscape `cookies.txt` files to handle YouTube bot-check prompts.
- **Resilient format handling** — uses a flexible `bv*`/`ba`/`b` format selector, enables `--remote-components ejs:github` for Deno JS challenge solving, and automatically retries once without `--format` or via `python -m yt_dlp` when needed.
- **Windows PowerShell 5.1 safe** — 100% ASCII-clean so it runs cleanly on both Windows PowerShell 5.1 and PowerShell 7+ without BOM encoding issues.

## Prerequisites

- **Windows** with **PowerShell 5.1** (built in) or **PowerShell 7+**
- **Jellyfin** (12+ recommended; compatible with earlier versions using the `Authorization` header) and an API key from **Dashboard -> API Keys**
- **yt-dlp** with `yt-dlp-ejs` and **Deno** (required for YouTube JS challenge solving):
  ```powershell
  python -m pip install -U --pre "yt-dlp[default,deno]"
  ```
  Or install the standalone binary via winget:
  ```powershell
  winget install yt-dlp.yt-dlp
  ```
- **ffmpeg** (installed and available in `PATH`, or pointed to via `$FfmpegPath`)
- *(Optional)* **Radarr** for automatic trailer downloads on import/upgrade
- *(Optional)* **Firefox** (recommended for `--cookies-from-browser`) or an exported Netscape `cookies.txt` file

Verify your tools before running:

```powershell
yt-dlp --version
ffmpeg -version
deno --version
```

## Quick Start

1. Save `Invoke-PopcornTrailer.ps1` to a scripts folder (e.g., `C:\scripts\Invoke-PopcornTrailer.ps1`).
2. Open the script and edit the `CONFIGURATION` block at the top:

| Variable | Default | Description |
| :--- | :--- | :--- |
| `$JellyfinUrl` | `http://localhost:8096` | Base URL of your Jellyfin server |
| `$ApiKey` | `""` | Jellyfin API key (falls back to `$env:JELLYFIN_API_KEY`) |
| `$LibraryNames` | `@()` | Leave empty to auto-discover all `movies` libraries, or specify names like `@("Movies")` |
| `$YtDlpPath` | `"yt-dlp"` | Executable name or full path to `yt-dlp.exe` |
| `$PythonPath` | `"python"` | Fallback Python executable for `python -m yt_dlp` |
| `$FfmpegPath` | `"ffmpeg"` | Executable name or full path to `ffmpeg.exe` |
| `$DefaultCookiesPath` | `""` | Default path to a Netscape-format `cookies.txt` file |
| `$DefaultCookiesFromBrowser` | `""` | Default browser for `--cookies-from-browser` (e.g., `"firefox"`, `"chrome:Default"`) |
| `$MaxHeight` | `1080` | Maximum video height (`1080`, `720`, etc.) |
| `$TrailerFormat` | `"mp4"` | Output container format (`mp4` or `mkv`) |
| `$CooldownSeconds` | `60` | Seconds to wait between downloads in batch scan mode |
| `$UseRemoteEjs` | `$true` | Passes `--remote-components ejs:github` to `yt-dlp` |
| `$DefaultDryRun` | `$false` | Preview missing trailers without downloading |
| `$DefaultForce` | `$false` | Re-download even if a matching trailer already exists |
| `$RefreshAfterDownload` | `$true` | Trigger a Jellyfin library refresh after new downloads |
| `$LogFile` | `C:\.jellyscripts\reports\PopcornTrailer.log` | Path for timestamped ASCII log output |

3. Run a dry run first to verify library discovery and missing trailer counts:

```powershell
.\Invoke-PopcornTrailer.ps1 -DryRun
```

## Usage Examples

Run a standard Jellyfin library scan using your in-script config:

```powershell
.\Invoke-PopcornTrailer.ps1
```

Use browser cookies (takes precedence over `-CookiesPath`):

```powershell
.\Invoke-PopcornTrailer.ps1 -CookiesFromBrowser "firefox"
```

Use a Netscape `cookies.txt` file:

```powershell
.\Invoke-PopcornTrailer.ps1 -CookiesPath "C:\scripts\cookies.txt"
```

Preview without downloading:

```powershell
.\Invoke-PopcornTrailer.ps1 -DryRun
```

Force re-download even when a trailer already exists:

```powershell
.\Invoke-PopcornTrailer.ps1 -Force
```

## Radarr Integration

1. In Radarr, go to **Settings -> Connect -> `+` -> Custom Script**.
2. Enter a **Name** (e.g., `Popcorn Trailer`).
3. Under **Notification Triggers**, check **On Import** and **On Upgrade**.
4. Set **Path** to:
   ```text
   C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe
   ```
5. Set **Arguments** to:
   ```text
   -NoProfile -ExecutionPolicy Bypass -File "C:\scripts\Invoke-PopcornTrailer.ps1"
   ```
6. Click **Test** (the script catches `$env:radarr_eventtype -ieq "Test"` and exits with code `0`), then click **Save**.

## Naming Convention

Trailers are saved alongside each movie file using the pattern:

```text
Movie Name (Year).ext
moviename-trailer (year).mp4
```

Existing files matching `*-trailer.(mp4|mkv|webm|mov|avi)` or `*-trailer (YYYY).(mp4|mkv|webm|mov|avi)` in the same folder are automatically skipped unless `-Force` is used.

## Troubleshooting

### `401 Unauthorized` when connecting to Jellyfin
Jellyfin 12+ disables the legacy `X-Emby-Token` header by default. This script uses `Authorization: MediaBrowser Token="..."`, which works on Jellyfin 12+ and earlier releases. If you still see `401`, confirm your API key in **Dashboard -> API Keys** hasn't been revoked or copied with extra spaces.

### `ModuleNotFoundError: No module named 'yt_dlp'`
If `Scripts\yt-dlp.exe` is a broken pip shim pointing at a Python environment without `yt_dlp`, reinstall into that Python environment:
```powershell
C:\Python312\python.exe -m pip install -U --pre "yt-dlp[default,deno]"
```
Verify with:
```powershell
C:\Python312\python.exe -m yt_dlp --version
```
Alternatively, install the standalone binary via `winget install yt-dlp.yt-dlp` and set `$YtDlpPath` to the full path of that `.exe`.

### `Requested format is not available` (with `[jsc:deno]`)
Even when Deno solves the JS challenge, outdated `yt-dlp-ejs` challenge solver scripts or YouTube SABR restrictions can cause format failures.
- Keep `$UseRemoteEjs = $true` so `--remote-components ejs:github` is passed automatically.
- Update `yt-dlp`, `yt-dlp-ejs`, and Deno together:
  ```powershell
  python -m pip install -U --pre "yt-dlp[default,deno]"
  ```
- Inspect what YouTube returned for a specific video ID:
  ```powershell
  yt-dlp --list-formats VIDEO_ID
  ```

### YouTube `403` or bot-check sign-in prompts
- Keep `$CooldownSeconds` at `60` or higher during batch library scans.
- Pass `-CookiesFromBrowser "firefox"` (Firefox works reliably while open on Windows; Chromium browsers like Chrome, Edge, and Brave often lock their cookie database unless closed) or export a Netscape `cookies.txt` file and pass `-CookiesPath`.

### PowerShell 5.1 parser errors (`string is missing the terminator`)
Windows PowerShell 5.1 reads UTF-8 files without a BOM as Windows-1252, which turns characters like em dashes into curly quotes. If you edit the script, keep it strictly ASCII-clean (plain `-`, `"`, and `'`) or save it as UTF-8 with BOM.

### Collections appearing in movie scans
Jellyfin stores Collections (`BoxSet`) outside your movie directories and may return them under recursive `/Items` queries if unfiltered. The script blocks them in three places: `ExcludeItemTypes=BoxSet,Folder,CollectionFolder,Series,Season,Episode`, verifying `$movie.Type -ieq "Movie"`, and checking each item's `Path` against the `Movies` library folders returned by Jellyfin.

### Empty `Directories` output on PowerShell 5.1
Wrapping `Invoke-RestMethod` directly in `@(...)` in PowerShell 5.1 can nest the `VirtualFolders` array as a single element, causing `Locations`, `CollectionType`, and `ItemId` to read empty. The script flattens the response into a `List[object]` and falls back to `LibraryOptions.PathInfos` if `Locations` is missing.

## Companion Script

If you run a full media suite alongside Jellyfin, **Find-PopcornDuplicates.ps1** pairs well with this script to auto-discover movie library folders, report duplicate and multi-version entries to the console and CSV, and optionally remove extra copies with confirmed permanent deletion for mapped drives.

## License

Released under the [MIT License](https://www.google.com/search?q=https%3A%2F%2Fopensource.org%2Flicenses%2FMIT) (or replace with your preferred license).
