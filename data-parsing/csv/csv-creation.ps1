# Creating CSV file with process information and exporting 
try {
    Get-Process | Select-Object -Property Name, Id, CPU, StartTime | Export-Csv -Path C:\Users\steve\OneDrive\Desktop\Process.csv -NoTypeInformation
    Write-Host "Process information exported to C:\Users\steve\OneDrive\Desktop\Process.csv successfully."
}
catch {
    Write-Host "An error occurred while exporting the process information to CSV."
}

Import-Csv -Path C:\Users\steve\OneDrive\Desktop\Process.csv

# Structuring incoming CSV data, exporting results, reimporting to view 
$data = Import-Csv -Path ./IPAddresses.csv
foreach ($row in $data) {
    try {
        $outputData = @{
            IPAddress = $row.IPAddress
            Department = $row.Department
            Hostname = (Resolve-DnsName $row.IPAddress -ErrorAction Stop).Name
            IsOnline = Test-Connection -ComputerName $row.IPAddress -Count 1 -Quiet
            Error = $null
        }
    }
    catch {
        $outputData.Error = $_.Exception.Message
    }
    finally {
        [PSCustomObject]$outputData | Export-Csv -Path ./Results.csv -Append -NoTypeInformation
    }
}

Import-Csv -Path ./Results.csv