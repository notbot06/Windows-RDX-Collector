<#
.SYNOPSIS
    Wallpaper-Collector: Exports OEM and Windows wallpapers
.DESCRIPTION
    Developed by notbot06 | https://github.com/notbot06
    Part of the Win-RDX-Collector project.
#>

$Vendor = (Get-CimInstance Win32_ComputerSystem).Manufacturer -replace '[\\\/\:\*\?\"<>\|]', '_'
$Model = (Get-CimInstance Win32_ComputerSystem).Model -replace '[\\\/\:\*\?\"<>\|]', '_'
$Datestamp = Get-Date -Format "yyyy-MM-dd"

$SourcePath = "C:\Windows\Web\Wallpaper"
$FolderID = "$Vendor" + "_" + "$Model"
$DestinationPath = Join-Path -Path $PSScriptRoot -ChildPath "Wallpapers\$Datestamp\$FolderID"

Write-Host "--- Wallpaper Collector by notbot06 ---" -ForegroundColor Magenta
Write-Host "Collecting Wallpapers..." -ForegroundColor Cyan

if (Test-Path $SourcePath) {
    New-Item -ItemType Directory -Path $DestinationPath -Force | Out-Null
    Copy-Item -Path "$SourcePath\*" -Destination $DestinationPath -Recurse -Container -ErrorAction SilentlyContinue
    Write-Host "Wallpapers saved to: $DestinationPath" -ForegroundColor Green
} else {
    Write-Host "Source wallpapers not found." -ForegroundColor Red
}