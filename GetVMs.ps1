Function Get-MyVMs($Server )# , $VM)
	{
	Write-Host "The Hyper-V server name that was passed to the function is: "$Server 
	Write-Host "The Virtual Machine name that was passed to the function is: "$VM
	Write-Host "The virtual machines on this server are: "
	Get-VM -ComputerName $Server # $VM
	}

#script body starts here
Cls
$Server="BadBoy"
#$VM = "LinuxUB24"
Get-MyVMs $Server #$VM 
