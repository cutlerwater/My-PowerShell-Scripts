Function Get-MyData{
	$Global:MyVar = Get-Process powershell
	Write-Host
	Write-Host "Function Output:"
	Write-Host 
	$MyVar }
	CLS
#Script Body

Get-MyData
Write-Host
Write-Host "Script Body Output:"
Write-Host

$MyVar