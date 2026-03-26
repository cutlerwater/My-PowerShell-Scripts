$MyPassword = Read-Host -AsSecureString | ConvertFrom-SecureString
$MyPassword | Out-File -FilePath C:\Data\Password.txt