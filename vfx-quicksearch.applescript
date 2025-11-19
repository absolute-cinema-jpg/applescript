set vfxDirectory to POSIX file "vfx folder directory"

set userInput to text returned of (display dialog "Which VFX folder?" & return & "FORMAT: 000_0000" default answer "")

set AppleScript's text item delimiters to "_"
set inputItems to every text item of userInput
set AppleScript's text item delimiters to ""

if userInput is "" then
	set filePath to vfxDirectory
else if userInput is "misc1" then
	set filePath to POSIX file "misc folder directory 1"
else if userInput is "misc2" then
	set filePath to POSIX file "misc folder directory 2"
else if userInput is "misc3" then
	set filePath to POSIX file "misc folder directory 3"
else
	set filePath to POSIX file (vfxDirectory & first item of inputItems & "/" & userInput)
end if

tell application "Finder"
	activate
	if (count of windows) > 0 then
		set target of front Finder window to filePath
	else
		open filePath
	end if
end tell