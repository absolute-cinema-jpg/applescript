set masterList to {Â
	{key:"folder1", path:POSIX file "folderpath1"}, Â
	{key:"folder2", path:POSIX file "folderpath2"}, Â
	{key:"folder3", path:POSIX file "folderpath3"}, Â
	{key:"file1", path:POSIX file "filepath1", isFile:true}, Â
	{key:"file2", path:POSIX file "filepath2", isFile:true}, Â
	{key:"file3", path:POSIX file "filepath3", isFile:true} Â
		}

set helpFilePath to POSIX file "helpfilepath"

set userInput to text returned of (display dialog "Enter your key words (type 'help' for directory list)" with title "Quicksearch" default answer "")

if userInput is "help" then
	tell application "Finder"
		open helpFilePath
	end tell
end if

set AppleScript's text item delimiters to " "
set inputItems to every text item of userInput
set AppleScript's text item delimiters to ""

set folderCount to 1
repeat with thisKey in inputItems
	repeat with thisLine in masterList
		if thisKey as string is equal to (key of thisLine) then
			set filePath to (path of thisLine)
			
			--error handling for no "isFile" in record
			try
				set isFile to (isFile of thisLine)
			on error
				set isFile to false
			end try
			
			tell application "Finder"
				if isFile is true then --IF FILE
					open filePath
				else --IF FOLDER
					activate
					if (count of windows) < folderCount then --make new windows if not enough
						make new Finder window
						set target of window 1 to filePath --newly created window will be 1st window
					else
						set target of window folderCount to filePath
					end if
					set folderCount to folderCount + 1
				end if
			end tell
			
		end if
	end repeat
end repeat