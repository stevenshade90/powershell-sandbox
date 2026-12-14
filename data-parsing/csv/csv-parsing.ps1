$fileName = "C:\Users\steve\Downloads\auto-maintenance-log.csv"

# Testing gathering the content of the CSV file
Get-Content -Path $fileName -Raw

# Using Import-Csv to parse the CSV file and display its content
$csvData = Import-Csv -Path $fileName
Write-Host $csvData.GetType()


# Checking row data
Write-Host $csvData[0]
Write-Host $csvData[1]

# $csvData is an array and can be iterated over
# Performing a basic query to filter the data 
$csvData | Where-Object { $_."Services Performed" -like "*Transmission*" } | Select-Object "Date", "Odometer", "Services Performed"

# Set new delimiter for the CSV file
(Get-Content $fileName -Raw).replace("_", ",") | Set-Content $fileName
Import-Csv -Path $fileName -Delimiter ","

Write-Host "Number of rows in the CSV file: $($csvData.Count)"

# New header
Import-Csv -Path $fileName -Header "The Date", "The Odometer", "The Servicer", "The Services Performed"