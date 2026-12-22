# Start by exporting all processes to desktop, saved as Excel sheet
Get-Process | Export-Excel "C:\Users\steve\source\repos\powershell-sandbox\data-parsing\excel\MyProcesses.xlsx"

# Add additional worksheets
Get-Process | Export-Excel "C:\Users\steve\source\repos\powershell-sandbox\data-parsing\excel\MyProcesses.xlsx" -WorksheetName "Worksheet2"
Get-Process | Export-Excel "C:\Users\steve\source\repos\powershell-sandbox\data-parsing\excel\MyProcesses.xlsx" -WorksheetName "Worksheet3"

# Reading the file
Import-Excel -Path "C:\Users\steve\source\repos\powershell-sandbox\data-parsing\excel\MyProcesses.xlsx"

# View current worksheets in the Excel file
Get-ExcelSheetInfo -Path "C:\Users\steve\source\repos\powershell-sandbox\data-parsing\excel\MyProcesses.xlsx"

$excelSheets = Get-ExcelSheetInfo -Path "C:\Users\steve\OneDrive\Desktop\MyProcesses.xlsx"
foreach ($sheet in $excelSheets) {
    $worksheetname = $sheet.Name
    $sheetRows = Import-Excel -Path "C:\Users\steve\OneDrive\Desktop\MyProcesses.xlsx" -WorkSheetName $worksheetname 
    $sheetRows | Select-Object -Property *,@{'Name'='Worksheet';'Expression'={ $worksheetname }}
}

# Testing calculated property 
Get-Process `
| Select-Object -Property *,
    @{Name = 'Timestamp';Expression = { Get-Date -Format 'MM-dd-yy hh:mm:ss' }},
    @{Name = "Location";Expression = {(Get-Location).Path}}`
| Export-Excel "C:\Users\steve\source\repos\powershell-sandbox\data-parsing\excel\MyProcesses.xlsx" -WorksheetName 'ProcessesOverTime' -Append

# Testing more specific output
Get-Service `
    | Select-Object -Property Name, Status, @{Name="Timestamp";Expression={Get-Date -Format 'MM-dd-yy hh:mm:ss'}} `
    | Export-Excel "C:\Users\steve\source\repos\powershell-sandbox\data-parsing\excel\MyProcesses.xlsx" -WorksheetName 'Services'

# Testing pivot tables
Import-Excel "C:\Users\steve\source\repos\powershell-sandbox\data-parsing\excel\MyProcesses.xlsx" -WorksheetName 'Services' `
    | Export-Excel -Path "C:\Users\steve\source\repos\powershell-sandbox\data-parsing\excel\MyProcesses.xlsx" -Show -IncludePivotTable `
        -PivotRows Name,Timestamp -PivotData @{Timestamp = 'count'} -PivotColumns Status