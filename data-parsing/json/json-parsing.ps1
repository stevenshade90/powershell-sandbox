# CD to directory 
Get-Content -Path .\json-data* -Raw

# Testing more structured display of the data
(Get-Content -Path .\json-data* -Raw | ConvertFrom-Json).People