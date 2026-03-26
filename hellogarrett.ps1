Function Display-HelloGarrett
{   
	$A = 7
	$B = 5
	echo $A * $B
	# Write-Host $C
	# This is the function
	Write-Host "PowerShell is executing the funtion"
	Write-Host "Hello Garrett"
}

# This is the main body

Write-Host "The main body is executing."
CLS
Write-Host "PowerShell is about to call the function."
Display-HelloGarrett # This is calling the function
Write-Host "The Script has returned to the main body"