
try {
    Get-Process | Select-Object -Property Name, Id, CPU, StartTime | Export-Csv -Path C:\Users\steve\OneDrive\Desktop\Process.csv -NoTypeInformation
    Write-Host "Process information exported to C:\Users\steve\OneDrive\Desktop\Process.csv successfully."
}
catch {
    Write-Host "An error occurred while exporting the process information to CSV."
}

Import-Csv -Path C:\Users\steve\OneDrive\Desktop\Process.csv