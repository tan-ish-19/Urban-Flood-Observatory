param([switch]$RebuildData)
$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
$envDirectory = Join-Path $PSScriptRoot '.venv'
$pythonExe = Join-Path $envDirectory 'Scripts\python.exe'
if (-not (Test-Path -LiteralPath $pythonExe)) {
    python -m venv $envDirectory
    if ($LASTEXITCODE -ne 0) { throw 'Install Python 3.12 and ensure python is on PATH.' }
}
& $pythonExe -m pip install -r (Join-Path $PSScriptRoot 'requirements-lock.txt')
if ($LASTEXITCODE -ne 0) { throw 'Dependency installation failed. See requirements and Python version in README.' }
& $pythonExe (Join-Path $PSScriptRoot 'data\restore_artifacts.py')
if ($LASTEXITCODE -ne 0) { throw 'Saved-artifact restoration failed.' }
if ($RebuildData) {
    Push-Location (Join-Path $PSScriptRoot 'code\Flood_Validation_Pipeline')
    try {
        & $pythonExe -m scripts.build_data
        if ($LASTEXITCODE -ne 0) { throw 'Rebuild failed. Full original inputs are required; see data/README.md.' }
    } finally { Pop-Location }
}
Write-Host 'Setup complete. Run .\run.ps1 -Port 8004'
