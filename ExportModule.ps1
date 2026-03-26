Function Get-MyVMs($Server) {
Get-VM -ComputerName $Server
}

Export-ModuleMember -Function 'Get-MyVMs'