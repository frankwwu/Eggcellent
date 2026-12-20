# Builds a portable, no-installer version of Eggcellent: a self-contained win-x64 publish,
# zipped up. No third-party tools required — just the .NET SDK (Compress-Archive is
# built into PowerShell). Simpler than the Inno Setup installer, at the cost of no Start
# Menu shortcut and no formal uninstaller — deleting the extracted folder removes the app.
#
# Run from anywhere; paths below are relative to this script's own location.
#
# Prerequisite: .NET 8 SDK   https://dotnet.microsoft.com/download

$ErrorActionPreference = "Stop"

$installerDir = $PSScriptRoot
$projectDir   = Split-Path $installerDir -Parent
$projectPath  = Join-Path $projectDir "Eggcellent.csproj"
$publishDir   = Join-Path $projectDir "bin\Release\net8.0-windows\win-x64\publish"
$outputDir    = Join-Path $installerDir "Output"
$zipPath      = Join-Path $outputDir "Eggcellent-portable-win-x64.zip"

Write-Host "==> Publishing Eggcellent (self-contained, win-x64)..." -ForegroundColor Cyan
dotnet publish $projectPath -c Release -r win-x64 --self-contained true -p:PublishReadyToRun=false
if ($LASTEXITCODE -ne 0) { throw "dotnet publish failed." }

New-Item -ItemType Directory -Force -Path $outputDir | Out-Null
if (Test-Path $zipPath) { Remove-Item $zipPath }

Write-Host "==> Zipping publish output..." -ForegroundColor Cyan
Compress-Archive -Path "$publishDir\*" -DestinationPath $zipPath

Write-Host ""
Write-Host "Done. Portable build is at $zipPath" -ForegroundColor Green
Write-Host "Users just unzip it anywhere and run Eggcellent.exe — no install step." -ForegroundColor Green
