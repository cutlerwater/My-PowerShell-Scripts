# Run PowerShell as Administrator
Install-PackageProvider -Name NuGet -Force
Install-Module -Name PSWindowsUpdate -Force
Import-Module PSWindowsUpdate
Get-WindowsUpdate
# Install all available updates and automatically reboot if required
Install-WindowsUpdate -AcceptAll -AutoReboot

