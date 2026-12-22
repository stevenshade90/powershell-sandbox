# CD to directory 
Get-Content -Path .\json-data* -Raw

# Testing more structured display of the data
(Get-Content -Path .\json-data* -Raw | ConvertFrom-Json).People

# Pulling previously created CSV data and converting to JSON
Import-Csv -Path "C:\Users\steve\source\repos\powershell-sandbox\data-parsing\csv\Results.csv" | ConvertTo-Json

# Pulling JSON data from a web request
$data = Invoke-WebRequest -Uri 'http://api.postcodes.io/random/postcodes'
$content = $data.Content | ConvertFrom-Json
$content.result 

# Simplifying pulling of JSON data with RestMethod
$data = Invoke-RestMethod -Uri 'http://api.postcodes.io/random/postcodes'
$data.result