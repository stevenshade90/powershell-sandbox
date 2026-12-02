# To be called from the local PC 
# => C:\Users\steve\source\repos\powershell-sandbox\remoting\remoting.ps1

# Check if the other pc is enabled for remoting (Test-WSMan) and if not, enable it (Enable-PSRemoting)
$RemoteComputerName = Read-Host "Enter the remote computer name to check for remoting"
Test-WSMan -ComputerName $RemoteComputerName

# If needed, add the other PC as a trusted host from the local PC
# Set-Item WSMan:\localhost\Client\TrustedHosts -Value $RemoteComputerName -Force

# View the currently trusted hosts (Get-Item WSMan:\localhost\Client\TrustedHosts)
$TrustedHosts = Get-Item WSMan:\localhost\Client\TrustedHosts
Write-Host "Currently trusted hosts: $($TrustedHosts.Value)"

# Execute a local script on the remote PC
# For the login credentials, run 'whoami' on the remote PC to get the username and use that for the credential prompt
$ExecutionScript = Read-Host "Enter the path to the script you want to execute on the remote PC"
Invoke-Command -ComputerName $RemoteComputerName -FilePath $ExecutionScript -Credential (Get-Credential)