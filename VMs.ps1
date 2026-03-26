Function Get-MyVMs($Server) {
Get-VM -ComputerName $Server
}

$Server = "BadBoy"
Get-MyVMs $Server 