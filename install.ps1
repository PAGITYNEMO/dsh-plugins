#Requires -Version 5.1
<#
.SYNOPSIS
    Install PAGITYNEMO's DSH plugins into a DeepSeek Harness profile.

.DESCRIPTION
    Installs the pinned Python dependencies, then asks the DSH CLI to install
    and enable the seven public repositories. Restart DSH Desktop when it finishes.

.EXAMPLE
    .\install.ps1
    .\install.ps1 -Profile desktop -Python "C:\Python311\python.exe"
#>
[CmdletBinding()]
param(
    [string]$Profile = 'desktop',
    [string]$Python = 'python',
    [switch]$SkipPythonDependencies
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repos = @(
    'dsh-ops-surface',
    'dsh-pdf-reader',
    'dsh-brep',
    'dsh-rigid',
    'dsh-topopt',
    'dsh-fit',
    'dsh-mech'
)

if (-not (Get-Command dsh -ErrorAction SilentlyContinue)) {
    throw 'The dsh command was not found on PATH. Open DSH Desktop once, then run this script from the DSH command runtime or add it to PATH.'
}

if (-not $SkipPythonDependencies) {
    Write-Host '[1/2] Installing Python dependencies (Python 3.11 x64 is recommended)...'
    & $Python -m pip install --disable-pip-version-check -r (Join-Path $PSScriptRoot 'requirements.txt')
    if ($LASTEXITCODE -ne 0) {
        throw "pip exited with code $LASTEXITCODE. Fix the Python environment, or install the packages manually and rerun with -SkipPythonDependencies."
    }
}
else {
    Write-Host '[1/2] Skipping Python dependencies as requested.'
}

Write-Host "[2/2] Installing and enabling seven plugins in DSH profile '$Profile'..."
$specs = $repos | ForEach-Object { "github:PAGITYNEMO/$_" }
& dsh plugin --profile $Profile add @specs
if ($LASTEXITCODE -ne 0) {
    throw "dsh plugin add exited with code $LASTEXITCODE."
}

Write-Host ''
Write-Host 'Installed: dsh-ops-surface, dsh-pdf-reader, dsh-brep, dsh-rigid, dsh-topopt, dsh-fit, dsh-mech.'
Write-Host 'Restart DSH Desktop (or open a new session if it reloads automatically).'
Write-Host 'Check the Plugins page: all seven custom bundles should be enabled.'
