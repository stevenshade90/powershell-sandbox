function Get-AllDirectories {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$pathAddress
    )

    try {
        $allSubDirectories = Get-ChildItem -Path $pathAddress -Directory
        Write-Host "Found $($allSubDirectories.Count) subdirectories in $pathAddress"
        return $allSubDirectories
    }
    catch {
        Write-Host "Error accessing path $pathAddress : $_"
        return
    }
}

function Rename-Directory {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$directoryPath,

        [Parameter(Mandatory)]
        [string]$valueToRemove
    )

    process {
        if ($directoryPath.Contains($valueToRemove)) {
            $indexOf = $directoryPath.IndexOf($valueToRemove)

            # Removes the "_Practice" part of the directory name and converts it to lowercase
            $updatedName = $directoryPath.Substring(0, $indexOf).ToLower()
        }
        else {
            $updatedName = $directoryPath.ToLower()
        }

        try {           
            # Further modify the name if it contains underscores by replacing them with hyphens
            # Change directory name with underscores to hyphens
            if ($updatedName.Contains("_")) {
                Rename-Item -Path $directoryPath -NewName $updatedName.Replace("_", "-") #-WhatIf
            }
            elseif ($updatedName.Contains(" ")) {
                Rename-Item -Path $directoryPath -NewName $updatedName.Replace(" ", "-") #-WhatIf
            }
            else {
                Rename-Item -Path $directoryPath -NewName $updatedName #-WhatIf 
            }

        }
        catch {
            Write-Host "Error renaming directory $($directoryPath): $_"
        }  
    }
}

$repoToModify = "C:\Users\steve\source\repos\azure-cloud-automation"
$script = Read-Host "Enter the value to remove from directory names"

$allDirectories = Get-AllDirectories -pathAddress $repoToModify
$allDirectories | ForEach-Object {
    Rename-Directory -directoryPath $_.FullName -valueToRemove $script
}