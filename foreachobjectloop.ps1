# For each object loop
CLS
$Servers=@('LinuxUB24', 'New Virtual Machine', 'Server', 'SQLServer', 'Windows 11 dev environment')
ForEach ($Server in $Servers)
	{
	Write-Host $Server
	}
Write-Host('The loop is done')