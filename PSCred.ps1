$user = "cutlerwater2@live.com"
$File = "C:\Data\Password.txt"
$MyCred=New-Object -TypeName System.Management.Automation.PSCredential -ArgumentList $user, (Get-Content $File | ConvertTo-SecureString)