Windows Powershell scripts to generate a text file of your videos (GetFilenames.ps1) and trim the beginning and/or end of your videos (TrimVideosv2.ps1). The two scripts work in conjunction with each other. After modifying the env variables in each script:

The trimvideosv2.ps1 script only works if there are more than 2 files to trim. It will error out if there is only one. That is one think I have yet to fix.

If the video filenames include dashes, go to that directory in the terminal and run the following command
	get-childitem *.* | foreach { rename-item $_ $_.Name.Replace("-", "_") }  or
	get-childitem *.* | foreach { rename-item $_ $_.Name.Replace(" - ", "_") }   if there are spaces around dash
cd to your Scripts directory
.\GetFilenames.ps1
open .\files.txt and add seconds to trim from front of video after the hyphen
.\TrimVideosv2.ps1
You review the output and move the new video to your main directory.

Notes:

The scripts will recurse through subdirectories.
I have only tested these with MP4 videos.
It does not look for chapters marked as advertisements.
The modified files are intended to be stored in a different directory than the source folder as it uses the same filename. TrimVideo has not been tested using the same source and destination folder.
Requires ffmpeg (and ffprobe) to be installed and its bin directory in your $path to run.
Open PowerShell as Administrator

