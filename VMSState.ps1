$VMs = "DC1", "2022", "RegularServer", "SQLServer", "Ubuntu 22.04 LTS", "Ubuntu 22.04 LTSCopy", "WebServer2022", "Windows 11 dev environment"
#$VMS | ForEach-Object {
$VMs | ForEach-Object -Parallel {
	Get-VM $_ -ComputerName BadBoy | Select-Object Name, State, Uptime}
#	}-ThrottleLimit 8