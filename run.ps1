param([int]$Port = 8004)
$ErrorActionPreference = 'Stop'
$pythonExe = Join-Path $PSScriptRoot '.venv\Scripts\python.exe'
if (-not (Test-Path -LiteralPath $pythonExe)) { throw 'Run .\setup.ps1 first.' }
& $pythonExe (Join-Path $PSScriptRoot 'data\restore_artifacts.py')
if ($LASTEXITCODE -ne 0) { throw 'Artifact restoration failed.' }
Push-Location (Join-Path $PSScriptRoot 'code\Flood_Validation_Pipeline')
try {
    Write-Host "Urban Flood Observatory: http://127.0.0.1:$Port"
    & $pythonExe -m uvicorn floodapp.server:app --host 127.0.0.1 --port $Port
    if ($LASTEXITCODE -ne 0) { throw 'Application server failed.' }
} finally { Pop-Location }
