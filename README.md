# 🍿 POPCORN2
Introducing Popcorn2, The Powershell Automated Movie Trailer Downloader.  Just like the original Popcorn, Popcorn2 can be used to add trailers to your movie collection and it can also be triggered by Radarr to keep your trailers up to date with your recent additions.  The difference is this does not utilize TMDB anymore and is no longer a Fork but all new code with a focus purely on trailers (for now).<br/>
<br/><br/>

### 📝 Changes to Popcorn2
- Complete rewrite from scratch.  Simplified it and added more end user control over variables.
- No longer using TMDB API to search.
- Now searches YouTube directly via YouTubeAPI v3.
- Removed the Name Fix flag as it is no longer needed by removing TMDB API and changing how it searches.
- Changed Status Messages.
- Added customizable timeout setting to help avoid throttling or flagging, basically try and look more human and less bot.
- Added a settings for the option to use a Cookies.txt or to pull Cookies from the Browser via YT-DLP.
- Removed the Install flag.  I'm going to assume you have the required software and keys.  If not, guides are provided.
- Added YT-DLP Directory setting.
- Removed Edit flag.  Now you'll have to open the script in an external text editor.
- Moved the Editable Settings to the very top of the Script so they are easier to locate and edit.
- Now it will retry downloading once if the first attempt fails.
- Added new Log format.  Script will show a general summary at the end but will write itemized details to a text file.
- Added YouTube and YT-DLP error message visibility for more transparency as to whats going on to help you troubleshoot errors.
- Removed the About flag, the information is now in this repo under About.md.
- Removed the Help flag, the help section has moved to this repo under Help.md.

### ✔️ Requirements
- YT-DLP
- FFMPEG
- Powershell 5+
- YouTube API Key
- A movie library with the naming convention {Movie Title} ({Release Year}), example: Fall Guy (2024), although it has found the correct trailer a few times for movies with a different naming convention as long as it's close to that format since I removed the TMDB search.

### ⚙️ Installation
- Download the script in a directory of your choice. <br/>
  If you want to connect it to Radarr make sure it is in a directory that is visible to your Radarr installation.
- Now you will need to edit the settings.<br/>
- Navigate to the folder you saved Popcorn2 in and open it in a text editor like Notepad.
- You must change the following settings for Popcorn2 to work:<br/>
  - ``$mediaRoot = "C:\Your\Movie\Collection"``<br/>
  Change C:\Your\Movie\Collection to the parent directory of your movie collection.<br/>For example if your movies are stored like this: M:\media\movies\movietitle (year)\files.<br/>You would set that to M:\media\movies.
  - ``$ytdlpCookies = "edge"``<br/>
  Change this to whatever browser would have your YouTube/Google Cookies.<br/>YT-DLP currently supports cookies from the following browsers:<br/>brave, chrome, chromium, edge, firefox, 
opera, safari, vivaldi, whale.
