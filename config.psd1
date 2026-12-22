# ===========================================================================
# popcorn.config.psd1 - External configuration for Popcorn (popcorn.ps1)
# Keep this file in the same directory as popcorn.ps1.
# Single backslashes work natively in .psd1 strings, and # starts a comment.
# ===========================================================================
@{
    # Jellyfin connection settings
    JellyfinUrl               = "http://192.168.1.158:8096"  # e.g. "http://localhost:8096" or "https://8096.m00nfire.xyz"
    ApiKey                    = "ac86517f37ff4d4eb21d7ce2d13802d0"  # Falls back to $env:JELLYFIN_API_KEY if empty

    # Leave empty @() to auto-grab ALL movie libraries & directories from Jellyfin.
    # Or list specific library names, e.g. @("Movies", "4K Movies").
    LibraryNames              = @("Movies")

    # Optional drive/folder path mapping: translates paths seen by Jellyfin (left)
    # to local paths on the machine running this script (right). Leave empty @{} if identical.
    PathMaps                  = @{
        "V:\media\movies" = "S:\media\movies"
        "J:\movies"       = "d:\movies"
        "x:\movies"       = "f:\movies"
    }

    # yt-dlp and ffmpeg settings
    YtDlpPath                 = "yt-dlp"   # Or e.g. "C:\Python312\Scripts\yt-dlp.exe"
    PythonPath                = "python"   # Used as fallback ("python -m yt_dlp") if yt-dlp fails/missing
    FfmpegPath                = "ffmpeg"   # Full path to ffmpeg.exe or "ffmpeg" if in PATH
    FfprobePath               = "ffprobe"  # Full path to ffprobe.exe (auto-resolved next to ffmpeg if set)
    DefaultCookiesPath        = ""         # Optional default path to cookies.txt (e.g. "C:\.jellyscripts\cookies.txt")
    DefaultCookiesFromBrowser = "Firefox"  # Optional: "chrome", "firefox", "edge", "brave" (or "chrome:Default")
    MaxHeight                 = 1080       # Max video height (e.g. 1080, 720)
    TrailerFormat             = "mp4"      # Output container format (mp4 or mkv)
    CooldownSeconds           = 600       # Seconds to wait between downloads in Jellyfin batch mode
    MaxCooldownSeconds        = 60         # Upper cap for bounded cooldown helpers
    UseRemoteEjs              = $true      # $true adds --remote-components ejs:github for YouTube JS challenges

    # Behavior flags
    DefaultDryRun             = $false     # $true to preview only without downloading
    DefaultForce              = $false     # $true to re-download even if a trailer already exists
    RefreshAfterDownload      = $true      # $true triggers a Jellyfin library scan after new downloads
    PageSize                  = 500        # Items fetched per Jellyfin API request
}
