# 🍿 POPCORN v2
  The Powershell Movie Companion Script.<br/>
  Introducing Popcorn v2.  Popcorn can be used to add trailers to your movie collection and it can also be triggered by Radarr to keep your trailers up to date with your recent additions.<br/>
<br/><br/>

### 📝 Changes
- Complete rewrite from scratch.
- No longer using TMDB API to search.
- Now searches YouTube directly via YouTubeAPI v3.
- Removed the Name Fix flag as it is no longer needed by removing TMDB API and changing how it searches.
- Changed Status Messages.
- Added customizable timeout setting to avoid throttling.
- Added a settings for the option to use a Cookies.txt or to pull Cookies from the Browser via YT-DLP.
- Removed the Install flag.
- Added YT-DLP Directory setting.
- Removed Edit flag.
- Moved the Editable Settings to the very top of the Script.
- Now it will retry downloading once if the first attempt fails.

### ✔️ Requirements
- YT-DLP
- FFMPEG
- Powershell 5+
- YouTube API Key
- A movie library with the naming convention {Movie Title} ({Release Year}), example: Fall Guy (2024), although it has found the correct trailer a few times for movies with a different naming convention as long as it's close to that format since I removed the TMDB search.
<br/>

### ⚙️ Installation
- Download the script in a directory of your choice. <br/>
  If you want to connect it to Radarr make sure it is in a directory that is visible to your Radarr installation.
- Open Powershell and navigate to the directory you saved Popcorn in.
- Run the following command ``./popcorn install``
- Now you will need to edit the settings.<br/>
  Run the following command ``./popcorn edit``
- You must change the following settings for Popcorn to work:<br/>
  - ``$libraryRoot = "C:\Your\Movie\Collection"``<br/>
  Change C:\Your\Movie\Collection to the parent directory of your movie collection.
  - ``$ytdlpCookies = "edge"``<br/>
  Change this to whatever browser would have your YouTube/Google Cookies.<br/>YT-DLP currently supports cookies from the following browsers:<br/>brave, chrome, chromium, edge, firefox, 
opera, safari, vivaldi, whale.
  - ``$tmdbApiKey = "TMDB-API-KEY"``<br/>
  Replace your 'TMDB-API-KEY' with your API Key from TMDB.<br/>This is required for the script to function.<br/>If you do not have one, please visit this website to create one:  https://www.themoviedb.org/settings/api/request
