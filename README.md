&lt;div align=&quot;center&quot;&gt;

&lt;h1&gt;Popcorn&lt;/h1&gt;

&lt;p&gt;&lt;strong&gt;Enterprise-grade, dual-mode movie trailer automation for Jellyfin 12+ and Radarr&lt;/strong&gt;&lt;/p&gt;

&lt;p&gt;&lt;em&gt;Local-first PowerShell suite powered by &lt;code&gt;yt-dlp&lt;/code&gt;, &lt;code&gt;FFmpeg&lt;/code&gt;, and &lt;code&gt;Deno&lt;/code&gt; — zero YouTube Data API keys required.&lt;/em&gt;&lt;/p&gt;

<br>

&lt;p&gt;
  &lt;img src=&quot;https://img.shields.io/badge/PowerShell-5.1%20%7C%207%2B-5391FE?style=for-the-badge&amp;logo=powershell&amp;logoColor=white&quot; alt=&quot;PowerShell 5.1 | 7+&quot;&gt;
  &lt;img src=&quot;https://img.shields.io/badge/Windows-10%20%7C%2011-0078D6?style=for-the-badge&amp;logo=windows&amp;logoColor=white&quot; alt=&quot;Windows 10 | 11&quot;&gt;
  &lt;img src=&quot;https://img.shields.io/badge/Jellyfin-12%2B-AA5CC3?style=for-the-badge&amp;logo=jellyfin&amp;logoColor=white&quot; alt=&quot;Jellyfin 12+&quot;&gt;
  &lt;img src=&quot;https://img.shields.io/badge/Radarr-Hook%20Ready-FFC230?style=for-the-badge&amp;logo=radarr&amp;logoColor=black&quot; alt=&quot;Radarr Hook Ready&quot;&gt;
&lt;/p&gt;

&lt;p&gt;
  &lt;img src=&quot;https://img.shields.io/badge/yt--dlp-stable%20%7C%20nightly-FF0000?style=flat-square&amp;logo=youtube&amp;logoColor=white&quot; alt=&quot;yt-dlp&quot;&gt;
  &lt;img src=&quot;https://img.shields.io/badge/FFmpeg-Stream%20Copy%20Merge-007808?style=flat-square&amp;logo=ffmpeg&amp;logoColor=white&quot; alt=&quot;FFmpeg&quot;&gt;
  &lt;img src=&quot;https://img.shields.io/badge/Deno-JS%20Runtime-000000?style=flat-square&amp;logo=deno&amp;logoColor=white&quot; alt=&quot;Deno&quot;&gt;
  &lt;img src=&quot;https://img.shields.io/badge/YouTube%20API-Not%20Required-2EA043?style=flat-square&quot; alt=&quot;No YouTube API Required&quot;&gt;
  &lt;img src=&quot;https://img.shields.io/badge/Direct%20Downloads-SHA--256%20Verified-6F42C1?style=flat-square&quot; alt=&quot;SHA-256 Verified&quot;&gt;
  &lt;img src=&quot;https://img.shields.io/badge/Output-MP4%20%7C%20MKV-0969DA?style=flat-square&quot; alt=&quot;Output MP4 or MKV&quot;&gt;
&lt;/p&gt;

<br>

&lt;p&gt;
  &lt;a href=&quot;#overview&quot;&gt;&lt;strong&gt;Overview&lt;/strong&gt;&lt;/a&gt; &amp;nbsp;&amp;bull;&amp;nbsp;
  &lt;a href=&quot;#architecture&quot;&gt;&lt;strong&gt;Architecture&lt;/strong&gt;&lt;/a&gt; &amp;nbsp;&amp;bull;&amp;nbsp;
  &lt;a href=&quot;#quick-start&quot;&gt;&lt;strong&gt;Quick Start&lt;/strong&gt;&lt;/a&gt; &amp;nbsp;&amp;bull;&amp;nbsp;
  &lt;a href=&quot;#configuration&quot;&gt;&lt;strong&gt;Configuration&lt;/strong&gt;&lt;/a&gt; &amp;nbsp;&amp;bull;&amp;nbsp;
  &lt;a href=&quot;#usage&quot;&gt;&lt;strong&gt;Usage&lt;/strong&gt;&lt;/a&gt; &amp;nbsp;&amp;bull;&amp;nbsp;
  &lt;a href=&quot;#radarr-integration&quot;&gt;&lt;strong&gt;Radarr&lt;/strong&gt;&lt;/a&gt; &amp;nbsp;&amp;bull;&amp;nbsp;
  &lt;a href=&quot;#troubleshooting&quot;&gt;&lt;strong&gt;Troubleshooting&lt;/strong&gt;&lt;/a&gt;
&lt;/p&gt;

&lt;/div&gt;

<br>

&lt;hr&gt;

&lt;h2 id=&quot;overview&quot;&gt;Overview&lt;/h2&gt;

Popcorn automates local movie trailer acquisition for self-hosted media servers without external API quotas or fragile third-party metadata plugins. A single script (`popcorn.ps1`) handles both real-time **Radarr** post-import hooks and scheduled or manual **Jellyfin 12+** library scans, backed by a declarative PowerShell data config (`config.psd1`) and a self-contained prerequisite installer (`req.ps1`).

&lt;table&gt;
  &lt;thead&gt;
    &lt;tr&gt;
      &lt;th width=&quot;33%&quot; align=&quot;left&quot;&gt;Dual-Mode Engine&lt;/th&gt;
      &lt;th width=&quot;33%&quot; align=&quot;left&quot;&gt;Jellyfin 12+ Native&lt;/th&gt;
      &lt;th width=&quot;33%&quot; align=&quot;left&quot;&gt;Multi-PC Path Mapping&lt;/th&gt;
    &lt;/tr&gt;
  &lt;/thead&gt;
  &lt;tbody&gt;
    &lt;tr&gt;
      &lt;td valign=&quot;top&quot;&gt;Automatically switches between &lt;strong&gt;Radarr Hook Mode&lt;/strong&gt; (&lt;code&gt;On Import&lt;/code&gt;, &lt;code&gt;On Upgrade&lt;/code&gt;, &lt;code&gt;Test&lt;/code&gt;) and &lt;strong&gt;Jellyfin Scan Mode&lt;/strong&gt; with zero manual flags.&lt;/td&gt;
      &lt;td valign=&quot;top&quot;&gt;Authenticates with the &lt;code&gt;Authorization: MediaBrowser Token=&quot;...&quot;&lt;/code&gt; header and auto-discovers folders from &lt;code&gt;/Library/VirtualFolders&lt;/code&gt;.&lt;/td&gt;
      &lt;td valign=&quot;top&quot;&gt;Translates mapped drive prefixes between your Jellyfin/Radarr server and the script host using longest-prefix-first &lt;code&gt;PathMaps&lt;/code&gt;.&lt;/td&gt;
    &lt;/tr&gt;
  &lt;/tbody&gt;
  &lt;thead&gt;
    &lt;tr&gt;
      &lt;th width=&quot;33%&quot; align=&quot;left&quot;&gt;Live Telemetry Bars&lt;/th&gt;
      &lt;th width=&quot;33%&quot; align=&quot;left&quot;&gt;Zero-Friction Setup&lt;/th&gt;
      &lt;th width=&quot;33%&quot; align=&quot;left&quot;&gt;Throttle &amp;amp; Fault Resilient&lt;/th&gt;
    &lt;/tr&gt;
  &lt;/thead&gt;
  &lt;tbody&gt;
    &lt;tr&gt;
      &lt;td valign=&quot;top&quot;&gt;Real-time console progress bars for &lt;code&gt;yt-dlp&lt;/code&gt; downloads, &lt;code&gt;FFmpeg&lt;/code&gt;/&lt;code&gt;ffprobe&lt;/code&gt; stream-copy merges, API pagination, and batch cooldowns.&lt;/td&gt;
      &lt;td valign=&quot;top&quot;&gt;&lt;code&gt;req.ps1&lt;/code&gt; installs and updates &lt;code&gt;yt-dlp&lt;/code&gt;, &lt;code&gt;FFmpeg&lt;/code&gt;, &lt;code&gt;ffprobe&lt;/code&gt;, and &lt;code&gt;Deno&lt;/code&gt; via &lt;code&gt;winget&lt;/code&gt; or SHA-256 verified portable downloads.&lt;/td&gt;
      &lt;td valign=&quot;top&quot;&gt;Includes &lt;code&gt;ejs:github&lt;/code&gt; remote components, cookie authentication, configurable cooldowns, and automatic format/Python fallback retries.&lt;/td&gt;
    &lt;/tr&gt;
  &lt;/tbody&gt;
&lt;/table&gt;

<br>

### Repository Contents

&lt;table&gt;
  &lt;thead&gt;
    &lt;tr&gt;
      &lt;th align=&quot;left&quot;&gt;File&lt;/th&gt;
      &lt;th align=&quot;left&quot;&gt;Role&lt;/th&gt;
      &lt;th align=&quot;left&quot;&gt;Notes&lt;/th&gt;
    &lt;/tr&gt;
  &lt;/thead&gt;
  &lt;tbody&gt;
    &lt;tr&gt;
      &lt;td&gt;&lt;code&gt;req.ps1&lt;/code&gt;&lt;/td&gt;
      &lt;td&gt;&lt;strong&gt;Prerequisite Installer &amp;amp; Updater&lt;/strong&gt;&lt;/td&gt;
      &lt;td&gt;Installs/updates &lt;code&gt;yt-dlp&lt;/code&gt;, &lt;code&gt;FFmpeg&lt;/code&gt;/&lt;code&gt;ffprobe&lt;/code&gt;, and &lt;code&gt;Deno&lt;/code&gt;; audits &lt;code&gt;PATH&lt;/code&gt; via &lt;code&gt;where.exe&lt;/code&gt;.&lt;/td&gt;
    &lt;/tr&gt;
    &lt;tr&gt;
      &lt;td&gt;&lt;code&gt;config.psd1&lt;/code&gt;&lt;/td&gt;
      &lt;td&gt;&lt;strong&gt;External Configuration&lt;/strong&gt;&lt;/td&gt;
      &lt;td&gt;Native PowerShell data file — supports &lt;code&gt;#&lt;/code&gt; comments and single-backslash Windows paths.&lt;/td&gt;
    &lt;/tr&gt;
    &lt;tr&gt;
      &lt;td&gt;&lt;code&gt;popcorn.ps1&lt;/code&gt;&lt;/td&gt;
      &lt;td&gt;&lt;strong&gt;Main Trailer Grabber&lt;/strong&gt;&lt;/td&gt;
      &lt;td&gt;Dual-mode automation for Radarr custom scripts and Jellyfin library scans.&lt;/td&gt;
    &lt;/tr&gt;
    &lt;tr&gt;
      &lt;td&gt;&lt;code&gt;popcorn.log&lt;/code&gt;&lt;/td&gt;
      &lt;td&gt;&lt;strong&gt;Runtime Log&lt;/strong&gt;&lt;/td&gt;
      &lt;td&gt;Auto-created as ASCII in the script directory (append-only; non-fatal on write errors).&lt;/td&gt;
    &lt;/tr&gt;
  &lt;/tbody&gt;
&lt;/table&gt;

> [!IMPORTANT]
> **Production Security Checklist:** Never commit a real `ApiKey` inside `config.psd1`. Keep a sanitized template in Git, or leave `ApiKey = ""` and supply the key via `$env:JELLYFIN_API_KEY`.

<br>

&lt;h2 id=&quot;architecture&quot;&gt;Architecture&lt;/h2&gt;

```mermaid
flowchart TD
    A["popcorn.ps1"] --> B{"Radarr env vars set?"}
    B -- "radarr_eventtype = Test" --> C["Log OK & exit 0 immediately"]
    B -- "radarr_movie_path set" --> D["Radarr Hook Mode"]
    B -- "None detected" --> E["Jellyfin Scan Mode"]

    D --> F["Apply PathMaps & skip browser cookies"]
    F --> G["Download via yt-dlp"]

    E --> H["Auth via MediaBrowser Token header"]
    H --> I["Query VirtualFolders & paginated /Items"]
    I --> J["Skip folders with existing *-trailer* file"]
    J --> G

    G --> K["Stream-copy merge via FFmpeg (-c copy)"]
    K --> L["Save: lowercase title (year)-trailer.ext"]
    L --> M{"Batch scan & downloads > 0?"}
    M -- "Yes" --> N["Cooldown countdown & POST /Library/Refresh"]
    M -- "No" --> O["Write summary to popcorn.log"]
```

<br>

&lt;h2 id=&quot;quick-start&quot;&gt;Quick Start&lt;/h2&gt;

**1. Install or update prerequisites**

```powershell
.\req.ps1
```

`req.ps1` automatically selects `Direct` (if `.\bin\yt-dlp.exe` already exists), `Winget` (if available), or `Direct` portable downloads into `.\bin`.

> [!NOTE]
> If `req.ps1` modifies your User `PATH`, **close and reopen PowerShell** before running `popcorn.ps1`.

**2. Configure `config.psd1`**

Keep `config.psd1` in the same directory as `popcorn.ps1`. Set your `JellyfinUrl`, `ApiKey` (or `$env:JELLYFIN_API_KEY`), `LibraryNames`, and any `PathMaps`.

**3. Verify with a dry run**

```powershell
.\popcorn.ps1 -DryRun
```

**4. Execute the library scan**

```powershell
.\popcorn.ps1
```

<br>

&lt;h2 id=&quot;configuration&quot;&gt;Configuration&lt;/h2&gt;

`popcorn.ps1` loads `config.psd1` from its own directory using `Import-PowerShellDataFile` (override with `-ConfigPath`).

```powershell
@{
    # Jellyfin connection
    JellyfinUrl               = "http://localhost:8096"
    ApiKey                    = ""   # Falls back to $env:JELLYFIN_API_KEY, then interactive prompt
    LibraryNames              = @("Movies")  # Use @() to auto-select all movie libraries

    # Optional drive mapping: Jellyfin/Radarr path (left) -> local path (right)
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
&lt;summary&gt;&lt;strong&gt;Click to expand full &lt;code&gt;config.psd1&lt;/code&gt; reference (19 keys)&lt;/strong&gt;&lt;/summary&gt;

<br>

&lt;table&gt;
  &lt;thead&gt;
    &lt;tr&gt;
      &lt;th align=&quot;left&quot;&gt;Key&lt;/th&gt;
      &lt;th align=&quot;left&quot;&gt;Default&lt;/th&gt;
      &lt;th align=&quot;left&quot;&gt;Description&lt;/th&gt;
    &lt;/tr&gt;
  &lt;/thead&gt;
  &lt;tbody&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;JellyfinUrl&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;&quot;&quot;&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Base URL of your Jellyfin server (e.g., &lt;code&gt;http://192.168.1.10:8096&lt;/code&gt;).&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;ApiKey&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;&quot;&quot;&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Jellyfin API key (&lt;code&gt;Dashboard &amp;rarr; API Keys&lt;/code&gt;). Falls back to &lt;code&gt;$env:JELLYFIN_API_KEY&lt;/code&gt;, then prompts interactively in scan mode.&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;LibraryNames&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;@()&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Library names to scan. Empty &lt;code&gt;@()&lt;/code&gt; scans all libraries with &lt;code&gt;CollectionType = &quot;movies&quot;&lt;/code&gt; (falls back to all libraries if none are marked).&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;PathMaps&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;@{}&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Translates path prefixes from Jellyfin/Radarr (keys) to local paths on the script host (values). Longest matching prefix wins.&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;YtDlpPath&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;&quot;yt-dlp&quot;&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Command name or full path to &lt;code&gt;yt-dlp.exe&lt;/code&gt;.&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;PythonPath&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;&quot;python&quot;&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Fallback runner (&lt;code&gt;python -m yt_dlp&lt;/code&gt;) if &lt;code&gt;yt-dlp&lt;/code&gt; is missing or raises &lt;code&gt;ModuleNotFoundError&lt;/code&gt;.&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;FfmpegPath&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;&quot;ffmpeg&quot;&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Command name or full path to &lt;code&gt;ffmpeg.exe&lt;/code&gt;. Enables stream-copy merge progress bars (adds &lt;code&gt;-movflags +faststart&lt;/code&gt; for &lt;code&gt;.mp4&lt;/code&gt;).&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;FfprobePath&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;&quot;ffprobe&quot;&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Command name or full path to &lt;code&gt;ffprobe.exe&lt;/code&gt; (auto-resolved next to &lt;code&gt;ffmpeg.exe&lt;/code&gt;) for accurate merge progress percentages.&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;DefaultCookiesPath&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;&quot;&quot;&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Optional path to a Netscape-format &lt;code&gt;cookies.txt&lt;/code&gt; file for &lt;code&gt;yt-dlp&lt;/code&gt;.&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;DefaultCookiesFromBrowser&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;&quot;&quot;&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Browser name/profile for &lt;code&gt;--cookies-from-browser&lt;/code&gt; (e.g., &lt;code&gt;Firefox&lt;/code&gt;, &lt;code&gt;chrome&lt;/code&gt;, &lt;code&gt;edge&lt;/code&gt;, &lt;code&gt;brave&lt;/code&gt;, or &lt;code&gt;chrome:Default&lt;/code&gt;). &lt;strong&gt;Ignored in Radarr mode&lt;/strong&gt; to prevent profile locks.&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;MaxHeight&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;1080&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Maximum video resolution height requested from &lt;code&gt;yt-dlp&lt;/code&gt;.&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;TrailerFormat&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;&quot;mp4&quot;&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Output container format (&lt;code&gt;mp4&lt;/code&gt; or &lt;code&gt;mkv&lt;/code&gt;).&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;CooldownSeconds&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;1367&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Seconds to wait between downloads in Jellyfin batch scan mode (helps prevent YouTube throttling).&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;MaxCooldownSeconds&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;60&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Upper cap used by the &lt;code&gt;Invoke-BoundedSleep&lt;/code&gt; helper function (not applied to the batch scan countdown loop).&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;UseRemoteEjs&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;$true&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Adds &lt;code&gt;--remote-components ejs:github&lt;/code&gt; to &lt;code&gt;yt-dlp&lt;/code&gt; for YouTube JS challenge solving.&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;DefaultDryRun&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;$false&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Enables dry-run preview mode by default (equivalent to &lt;code&gt;-DryRun&lt;/code&gt;).&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;DefaultForce&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;$false&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Re-downloads even if a matching trailer already exists (equivalent to &lt;code&gt;-Force&lt;/code&gt;).&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;RefreshAfterDownload&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;$true&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Sends &lt;code&gt;POST /Library/Refresh&lt;/code&gt; to Jellyfin after a batch scan downloads at least one new trailer.&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;PageSize&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;500&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Number of movie items requested per Jellyfin &lt;code&gt;/Items&lt;/code&gt; API page.&lt;/td&gt;&lt;/tr&gt;
  &lt;/tbody&gt;
&lt;/table&gt;

&lt;/details&gt;

<br>

&lt;h2 id=&quot;usage&quot;&gt;Usage&lt;/h2&gt;

### `popcorn.ps1` — Trailer Grabber

```powershell
# Standard Jellyfin library scan
.\popcorn.ps1

# Dry run with an alternate configuration file
.\popcorn.ps1 -ConfigPath "D:\configs\4k.psd1" -DryRun

# Force re-download using a Netscape cookies.txt file
.\popcorn.ps1 -CookiesPath "C:\tools\cookies.txt" -Force

# Override browser cookie extraction for a single run
.\popcorn.ps1 -CookiesFromBrowser "chrome:Default"
```

&lt;details&gt;
&lt;summary&gt;&lt;strong&gt;Click to expand &lt;code&gt;popcorn.ps1&lt;/code&gt; CLI parameters&lt;/strong&gt;&lt;/summary&gt;

<br>

&lt;table&gt;
  &lt;thead&gt;
    &lt;tr&gt;
      &lt;th align=&quot;left&quot;&gt;Parameter&lt;/th&gt;
      &lt;th align=&quot;left&quot;&gt;Type&lt;/th&gt;
      &lt;th align=&quot;left&quot;&gt;Description&lt;/th&gt;
    &lt;/tr&gt;
  &lt;/thead&gt;
  &lt;tbody&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;-ConfigPath&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;string&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Custom path to a &lt;code&gt;.psd1&lt;/code&gt; config file (defaults to &lt;code&gt;config.psd1&lt;/code&gt; next to &lt;code&gt;popcorn.ps1&lt;/code&gt;).&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;-CookiesPath&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;string&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Path to a Netscape-format &lt;code&gt;cookies.txt&lt;/code&gt; file (overrides &lt;code&gt;DefaultCookiesPath&lt;/code&gt;).&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;-CookiesFromBrowser&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;string&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Browser name/profile for &lt;code&gt;--cookies-from-browser&lt;/code&gt; (takes precedence over &lt;code&gt;-CookiesPath&lt;/code&gt;).&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;-DryRun&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;switch&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Logs planned searches and output paths without running &lt;code&gt;yt-dlp&lt;/code&gt;.&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;-Force&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;switch&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Downloads a trailer even if a matching &lt;code&gt;*-trailer*&lt;/code&gt; file already exists.&lt;/td&gt;&lt;/tr&gt;
  &lt;/tbody&gt;
&lt;/table&gt;

&lt;/details&gt;

<br>

### `req.ps1` — Prerequisite Installer & Updater

```powershell
# Auto-detect install method (Direct if bin\yt-dlp.exe exists, else Winget, else Direct)
.\req.ps1

# Portable install into a custom directory without modifying User PATH
.\req.ps1 -InstallMethod Direct -ToolsDir "C:\tools\popcorn-bin" -SkipPathUpdate

# Install/upgrade yt-dlp nightly via winget and skip Deno
.\req.ps1 -InstallMethod Winget -YtDlpChannel nightly -SkipDeno

# Force fresh downloads in Direct mode
.\req.ps1 -InstallMethod Direct -Force
```

&lt;details&gt;
&lt;summary&gt;&lt;strong&gt;Click to expand &lt;code&gt;req.ps1&lt;/code&gt; CLI parameters&lt;/strong&gt;&lt;/summary&gt;

<br>

&lt;table&gt;
  &lt;thead&gt;
    &lt;tr&gt;
      &lt;th align=&quot;left&quot;&gt;Parameter&lt;/th&gt;
      &lt;th align=&quot;left&quot;&gt;Allowed Values&lt;/th&gt;
      &lt;th align=&quot;left&quot;&gt;Default&lt;/th&gt;
      &lt;th align=&quot;left&quot;&gt;Description&lt;/th&gt;
    &lt;/tr&gt;
  &lt;/thead&gt;
  &lt;tbody&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;-InstallMethod&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;Auto&lt;/code&gt;, &lt;code&gt;Direct&lt;/code&gt;, &lt;code&gt;Winget&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;Auto&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Selects &lt;code&gt;winget&lt;/code&gt; or direct portable downloads into &lt;code&gt;-ToolsDir&lt;/code&gt;.&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;-YtDlpChannel&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;stable&lt;/code&gt;, &lt;code&gt;nightly&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;stable&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Chooses the &lt;code&gt;yt-dlp&lt;/code&gt; release channel or &lt;code&gt;winget&lt;/code&gt; package ID.&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;-ToolsDir&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;string&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;.\bin&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Target directory for &lt;code&gt;Direct&lt;/code&gt; portable downloads.&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;-SkipDeno&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;switch&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;off&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Skips installing/updating &lt;code&gt;Deno&lt;/code&gt;.&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;-SkipPathUpdate&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;switch&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;off&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Skips permanently updating User &lt;code&gt;PATH&lt;/code&gt; (still prepended for the current session).&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;code&gt;-Force&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;switch&lt;/code&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;off&lt;/code&gt;&lt;/td&gt;&lt;td&gt;Forces fresh downloads instead of running self-updates/version checks.&lt;/td&gt;&lt;/tr&gt;
  &lt;/tbody&gt;
&lt;/table&gt;

&lt;/details&gt;

> [!TIP]
> Direct downloads for `FFmpeg` and `Deno` require 64-bit Windows (`x64` or `ARM64`). Both `yt-dlp` and `FFmpeg` direct downloads are verified against upstream SHA-256 checksums.

<br>

&lt;h2 id=&quot;radarr-integration&quot;&gt;Radarr Integration&lt;/h2&gt;

`popcorn.ps1` automatically enters **Radarr Hook Mode** whenever `$env:radarr_eventtype` or `$env:radarr_movie_path` is set.

1. In Radarr, navigate to **Settings → Connect → `+` → Custom Script**.
2. Configure the connection:

&lt;table&gt;
  &lt;thead&gt;
    &lt;tr&gt;
      &lt;th align=&quot;left&quot;&gt;Field&lt;/th&gt;
      &lt;th align=&quot;left&quot;&gt;Value&lt;/th&gt;
    &lt;/tr&gt;
  &lt;/thead&gt;
  &lt;tbody&gt;
    &lt;tr&gt;&lt;td&gt;&lt;strong&gt;Name&lt;/strong&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;Popcorn&lt;/code&gt;&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;strong&gt;Notification Triggers&lt;/strong&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;On Import&lt;/code&gt;, &lt;code&gt;On Upgrade&lt;/code&gt;&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;strong&gt;Path&lt;/strong&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;powershell.exe&lt;/code&gt;&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;strong&gt;Arguments&lt;/strong&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;-NoProfile -ExecutionPolicy Bypass -File &quot;C:\path\to\popcorn.ps1&quot;&lt;/code&gt;&lt;/td&gt;&lt;/tr&gt;
  &lt;/tbody&gt;
&lt;/table&gt;

3. Click **Test** — `popcorn.ps1` handles `radarr_eventtype = Test` with an instant exit code `0` before clearing the console or resolving `yt-dlp`.

> [!NOTE]
> Radarr mode automatically skips `DefaultCookiesFromBrowser` to avoid browser profile locks under service contexts. Set `DefaultCookiesPath` to an exported Netscape `cookies.txt` file if Radarr needs authenticated `yt-dlp` requests.

<br>

&lt;h2 id=&quot;output-naming&quot;&gt;Output &amp;amp; Logging&lt;/h2&gt;

&lt;table&gt;
  &lt;thead&gt;
    &lt;tr&gt;
      &lt;th align=&quot;left&quot;&gt;Artifact&lt;/th&gt;
      &lt;th align=&quot;left&quot;&gt;Pattern / Behavior&lt;/th&gt;
    &lt;/tr&gt;
  &lt;/thead&gt;
  &lt;tbody&gt;
    &lt;tr&gt;&lt;td&gt;&lt;strong&gt;Trailer Filename&lt;/strong&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;&amp;lt;lowercase title&amp;gt; (&amp;lt;year&amp;gt;)-trailer.&amp;lt;TrailerFormat&amp;gt;&lt;/code&gt; &amp;nbsp;&lt;em&gt;(omits &lt;code&gt;(&amp;lt;year&amp;gt;)&lt;/code&gt; if unavailable; strips &lt;code&gt;\ / : * ? &quot; &amp;lt; &amp;gt; |&lt;/code&gt;)&lt;/em&gt;&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;strong&gt;Destination&lt;/strong&gt;&lt;/td&gt;&lt;td&gt;Saved in the exact same directory as the movie file&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;strong&gt;Duplicate Detection&lt;/strong&gt;&lt;/td&gt;&lt;td&gt;Regex: &lt;code&gt;-trailer(\s*\(\d{4}\))?\.(mp4|mkv|webm|mov|avi)$&lt;/code&gt;&lt;/td&gt;&lt;/tr&gt;
    &lt;tr&gt;&lt;td&gt;&lt;strong&gt;Log File&lt;/strong&gt;&lt;/td&gt;&lt;td&gt;&lt;code&gt;popcorn.log&lt;/code&gt; in the script directory (ASCII, append-only; write errors are non-fatal)&lt;/td&gt;&lt;/tr&gt;
  &lt;/tbody&gt;
&lt;/table&gt;

<br>

&lt;h2 id=&quot;troubleshooting&quot;&gt;Troubleshooting&lt;/h2&gt;

&lt;table&gt;
  &lt;thead&gt;
    &lt;tr&gt;
      &lt;th width=&quot;34%&quot; align=&quot;left&quot;&gt;Symptom&lt;/th&gt;
      &lt;th width=&quot;66%&quot; align=&quot;left&quot;&gt;Resolution&lt;/th&gt;
    &lt;/tr&gt;
  &lt;/thead&gt;
  &lt;tbody&gt;
    &lt;tr&gt;
      &lt;td&gt;&lt;code&gt;ModuleNotFoundError: No module named &#39;yt_dlp&#39;&lt;/code&gt;&lt;/td&gt;
      &lt;td&gt;&lt;code&gt;popcorn.ps1&lt;/code&gt; retries once via &lt;code&gt;python -m yt_dlp&lt;/code&gt;. For a permanent fix, run &lt;code&gt;.\req.ps1 -InstallMethod Direct&lt;/code&gt; and remove or deprioritize any &lt;code&gt;Python*\Scripts\yt-dlp.exe&lt;/code&gt; on &lt;code&gt;PATH&lt;/code&gt;.&lt;/td&gt;
    &lt;/tr&gt;
    &lt;tr&gt;
      &lt;td&gt;&lt;code&gt;Requested format is not available&lt;/code&gt;&lt;/td&gt;
      &lt;td&gt;&lt;code&gt;popcorn.ps1&lt;/code&gt; automatically retries once without &lt;code&gt;--format&lt;/code&gt; using &lt;code&gt;yt-dlp&lt;/code&gt;&#39;s default format selection.&lt;/td&gt;
    &lt;/tr&gt;
    &lt;tr&gt;
      &lt;td&gt;YouTube &lt;code&gt;403&lt;/code&gt; / bot-check sign-in prompt&lt;/td&gt;
      &lt;td&gt;Keep &lt;code&gt;UseRemoteEjs = $true&lt;/code&gt;, install &lt;code&gt;Deno&lt;/code&gt; via &lt;code&gt;req.ps1&lt;/code&gt;, configure cookies (&lt;code&gt;DefaultCookiesFromBrowser&lt;/code&gt; for scans or &lt;code&gt;DefaultCookiesPath&lt;/code&gt; for Radarr), and raise &lt;code&gt;CooldownSeconds&lt;/code&gt;.&lt;/td&gt;
    &lt;/tr&gt;
    &lt;tr&gt;
      &lt;td&gt;&lt;code&gt;ffmpeg not found&lt;/code&gt; warning&lt;/td&gt;
      &lt;td&gt;&lt;code&gt;popcorn.ps1&lt;/code&gt; falls back to &lt;code&gt;yt-dlp&lt;/code&gt;&#39;s built-in merge without the custom FFmpeg progress bar. Run &lt;code&gt;.\req.ps1&lt;/code&gt; and reopen PowerShell.&lt;/td&gt;
    &lt;/tr&gt;
    &lt;tr&gt;
      &lt;td&gt;Execution policy blocked&lt;/td&gt;
      &lt;td&gt;Launch with &lt;code&gt;powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\popcorn.ps1&lt;/code&gt; (or &lt;code&gt;.\req.ps1&lt;/code&gt;).&lt;/td&gt;
    &lt;/tr&gt;
    &lt;tr&gt;
      &lt;td&gt;Jellyfin &lt;code&gt;401 Unauthorized&lt;/code&gt;&lt;/td&gt;
      &lt;td&gt;Jellyfin 12+ requires &lt;code&gt;Authorization: MediaBrowser Token=&quot;...&quot;&lt;/code&gt;. Confirm &lt;code&gt;ApiKey&lt;/code&gt; in &lt;code&gt;config.psd1&lt;/code&gt; (or &lt;code&gt;$env:JELLYFIN_API_KEY&lt;/code&gt;) matches an active key in &lt;strong&gt;Dashboard &amp;rarr; API Keys&lt;/strong&gt;.&lt;/td&gt;
    &lt;/tr&gt;
  &lt;/tbody&gt;
&lt;/table&gt;

<br>

&lt;hr&gt;

&lt;div align=&quot;center&quot;&gt;

&lt;p&gt;&lt;strong&gt;Popcorn&lt;/strong&gt; &amp;bull; Automated Trailer Pipeline for Jellyfin 12+ &amp;amp; Radarr&lt;/p&gt;

&lt;p&gt;&lt;a href=&quot;#popcorn&quot;&gt;Back to top &amp;uarr;&lt;/a&gt;&lt;/p&gt;

&lt;/div&gt;
