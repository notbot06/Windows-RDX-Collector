<#
.SYNOPSIS
    RDX-Collector: Exports Retail Demo assets from C:\ProgramData
.DESCRIPTION
    Developed by notbot06 | https://github.com/notbot06
    Part of the Win-RDX-Collector project.
#>

$Vendor = (Get-CimInstance Win32_ComputerSystem).Manufacturer -replace '[\\\/\:\*\?\"<>\|]', '_'
$Model = (Get-CimInstance Win32_ComputerSystem).Model -replace '[\\\/\:\*\?\"<>\|]', '_'
$Datestamp = Get-Date -Format "yyyy-MM-dd"

$SourcePath = "C:\ProgramData\Microsoft\Windows\RetailDemo"
$FolderID = "$Vendor" + "_" + "$Model"
$DestinationPath = Join-Path -Path $PSScriptRoot -ChildPath "RDX-Assets\$Datestamp\$FolderID"

Write-Host "--- RDX Collector by notbot06 ---" -ForegroundColor Magenta
Write-Host "Searching for RDX Assets..." -ForegroundColor Cyan

if (Test-Path $SourcePath) {
    $Files = Get-ChildItem -Path $SourcePath -Recurse -File
    if ($Files) {
        Write-Host "Files found. Exporting to: $DestinationPath" -ForegroundColor Green
        New-Item -ItemType Directory -Path $DestinationPath -Force | Out-Null
        Copy-Item -Path "$SourcePath\*" -Destination $DestinationPath -Recurse -Container -ErrorAction SilentlyContinue
    } else {
        Write-Host "RetailDemo folder is empty. Skipping." -ForegroundColor Yellow
    }
} else {
    Write-Host "RetailDemo folder not found." -ForegroundColor Red
}