# Builds EggcellentSetup.exe end to end:
#   1. dotnet publish — self-contained win-x64 build (no .NET runtime required on the
#      target machine, at the cost of a larger install size).
#   2. ISCC.exe (Inno Setup Compiler) — packages that publish output into an installer.
#
# Run from anywhere; paths below are relative to this script's own location.
#
# Prerequisites:
#   - .NET 8 SDK           https://dotnet.microsoft.com/download
#   - Inno Setup 6         https://jrsoftware.org/isdl.php  (installs ISCC.exe)

$ErrorActionPreference = "Stop"

$installerDir = $PSScriptRoot
$projectDir   = Split-Path $installerDir -Parent
$projectPath  = Join-Path $projectDir "Eggcellent.csproj"
$iscc         = "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe"

Write-Host "==> Publishing Eggcellent (self-contained, win-x64)..." -ForegroundColor Cyan
dotnet publish $projectPath -c Release -r win-x64 --self-contained true -p:PublishReadyToRun=false
if ($LASTEXITCODE -ne 0) { throw "dotnet publish failed." }

if (-not (Test-Path $iscc)) {
    throw "Inno Setup Compiler not found at `"$iscc`". Install Inno Setup 6 from https://jrsoftware.org/isdl.php, or edit `$iscc in this script to point at ISCC.exe."
}

Write-Host "==> Compiling installer..." -ForegroundColor Cyan
& $iscc "$installerDir\Eggcellent.iss"
if ($LASTEXITCODE -ne 0) { throw "Inno Setup compilation failed." }

Write-Host ""
Write-Host "Done. Installer is at $installerDir\Output\EggcellentSetup.exe" -ForegroundColor Green
