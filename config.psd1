@{
    JellyfinUrl               = "https://jellyfin.url:8096"
    ApiKey                    = "jellyfin_api_key"

    LibraryNames              = @("Movies")

    PathMaps                  = @{
    }

    YtDlpPath                 = "yt-dlp"  
    PythonPath                = "python" 
    FfmpegPath                = "ffmpeg" 
    FfprobePath               = "ffprobe"
    DefaultCookiesPath        = ""       
    DefaultCookiesFromBrowser = "Firefox"
    MaxHeight                 = 1080     
    TrailerFormat             = "mp4"    
    CooldownSeconds           = 60     
    MaxCooldownSeconds        = 60       
    UseRemoteEjs              = $true    
    DefaultDryRun             = $false   
    DefaultForce              = $false   
    RefreshAfterDownload      = $true     
    PageSize                  = 500     
}
