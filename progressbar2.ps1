$oldForeground = $host.PrivateData.ProgressForegroundColor
$oldBackground = $host.PrivateData.ProgressBackgroundColor
# $other = $host.PrivateData.Progre

# Set new colors (ConsoleColor values)
$host.PrivateData.ProgressForegroundColor = 'Green'
$host.PrivateData.ProgressBackgroundColor = 'DarkRed'

foreach ($I in 1..100)
	{ 
	Write-Progress -ID 0 -Activity "Overall Task in Progress" -Status "$I% Complete:" -PercentComplete $I
	foreach ($P in 1..50)
		{ 
		Write-Progress -ID 1 -Activity "Sub-Task in Progress" -Status "$P Complete:" -PercentComplete $P
		
		}
	
	}
	
	$host.PrivateData.ProgressForegroundColor = $oldForeground
$host.PrivateData.ProgressBackgroundColor = $oldBackground