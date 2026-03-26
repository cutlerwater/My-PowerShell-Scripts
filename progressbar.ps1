# Save current colors so you can restore them later
$oldForeground = $host.PrivateData.ProgressForegroundColor
$oldBackground = $host.PrivateData.ProgressBackgroundColor
# $other = $host.PrivateData.Progre

# Set new colors (ConsoleColor values)
$host.PrivateData.ProgressForegroundColor = 'Green'
$host.PrivateData.ProgressBackgroundColor = 'DarkRed'

# Show a sample progress bar
for ($i = 1; $i -le 100; $i++) {
	#Write-Progress -ID 0 "$i Complete"
    Write-Progress -Activity "Processing... be patient" -Status "$i% Complete" -PercentComplete $i
    Start-Sleep -Milliseconds 5
	
}

# Restore original colors
$host.PrivateData.ProgressForegroundColor = $oldForeground
$host.PrivateData.ProgressBackgroundColor = $oldBackground


