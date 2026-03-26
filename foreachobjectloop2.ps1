# For each object loop
CLS
$Servers=@('BadBoy')
ForEach ($Server in $Servers)
	{
	Write-Host ('These are the virtual machines hosted on server') $Server
	$VMs=Get-VM -ComputerName $Server
	Write-Host $VMs.Name
	Write-Host(' ')
	}
Write-Host('The loop is done')