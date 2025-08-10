del D:\Scripts\files.txt
get-childitem -Path D:\PlayOn -recurse -File | ForEach-Object { $_.FullName + "-"} >> D:\Scripts\files.txt

