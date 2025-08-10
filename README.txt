
Open Terminal as Administrator

If the video filenames include dashes, go to that directory in the terminal and run the following command
	get-childitem *.* | foreach { rename-item $_ $_.Name.Replace("-", "_") }  or
	get-childitem *.* | foreach { rename-item $_ $_.Name.Replace(" - ", "_") }   if there are spaces around dash
cd D:\Scripts
.\GetFilenames.ps1
open .\files.txt and add seconds to trim from front of video after the hyphen
.\TrimVideosv2.ps1