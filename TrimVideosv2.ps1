# Update $InputFolder and $OutputFolder
$InputFolder = "D:\PlayOn";
$OutputFolder = "D:\Temp";

#Remove the following seconds from the end of the file.
$TrimEnd = 10

#Ensure the input directory exists. We can't actually do anything if it doesn't.
If(!(Test-Path $InputFolder)) {
	write-host "Failure: Source directory ($InputFolder) does not exist. Exiting" -foreground "red"
	Exit(1)
}
#Ensure the output directory exists. Create it and any subfolders if they don't.
If(!(Test-Path $OutputFolder)) {
	write-host "Creating output directory and subdirectories: $OutputFolder" -foreground "green"
	New-Item -ItemType Directory -Force -Path $OutputFolder
	If(!(Test-Path $OutputFolder)) {
		write-host "Failure: Unable to create output directory ($OutputFolder). Exiting" -foreground "red"
		Exit(1)
	}
	# Recreate directory structure from $InputFolder to $OutputFolder; /e (copy subfolders) /xf * (exclude all files)
	robocopy "$InputFolder" "$OutputFolder" /e /xf *;
	echo("Updated file will be moved to $OutputFolder")
}

$ListsFiles = Get-Content "D:\Scripts\files.txt"
$FullNames = get-childitem -Path $InputFolder -recurse -File | ForEach-Object { $_.FullName}
$FileNames = get-childitem -Path $InputFolder -recurse -File | ForEach-Object { $_.Name }
If ($FullNames.count -eq $FileNames.count) {
	$i = 0
	while ($i -lt $FileNames.count) {

	# Create full input path and filename for video file
		$FileName = $FileNames[$i]
#		echo $FileName
		$Inputfull = $FullNames[$i]
#		echo $Inputfull	
		
	# Create full output path and filename for video file
		$OutputPath = echo $FullNames[$i] | split-path | ForEach-Object {$_ -Replace [Regex]::Escape("$InputFolder"), "$OutputFolder"}
#		echo $OutputPath
		$OutputFull = $OutputPath+"\"+$FileName
#		echo $OutputFull
	
	#Ensure the output directory exists. Create it if they don't.
		If(!(Test-Path $OutputPath)) {
			write-host "Creating output directory: $OutputPath" -foreground "green"
			New-Item -ItemType Directory -Force -Path $OutputPath
			If(!(Test-Path $OutputPath)) {
				write-host "Failure: Unable to create output directory ($OutputPath). Exiting" -foreground "red"
				Exit(1)
			}
		}

		$input_dur = [math]::round((ffprobe -v error -show_entries format=duration -of default=noprint_wrappers=1:nokey=1 "$Inputfull"));
#		echo $input_dur

	#Remove the following seconds from the start of the file.
		$words = $ListsFiles[$i].Split("-")
		if ($words[1] -eq "" ) {
			$TrimStart = 10
		}
		else {
			$TrimStart = $words[1]
		}
#		echo $TrimStart

		$output_duration=$input_dur-$TrimStart-$TrimEnd;
#		echo $output_duration
		
		$ArgumentList = '-i "{0}" -v 0 -ss {1} -t {2} -vcodec copy -acodec copy "{3}"' -f $Inputfull, $TrimStart, $output_duration, $OutputFull;
		Write-Host "Start: " -NoNewline
		Write-Host (get-date).ToString('T')"  "
		Write-Host -ForegroundColor Green -Object $ArgumentList;   
		Start-Process -FilePath ffmpeg -ArgumentList $ArgumentList -Wait -NoNewWindow;
		Write-Host "Stop:  " -NoNewline
		Write-Host (get-date).ToString('T')"  "
		$i++ 
		}
}

