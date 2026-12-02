$ErrorActionPreference = 'Stop'
$parts = @(Get-ChildItem -LiteralPath $PSScriptRoot -Filter 'data.zip.part*' | Sort-Object Name)
$destination = Join-Path $PSScriptRoot 'data.zip'
$stream = [System.IO.File]::Create($destination)
try {
    foreach ($part in $parts) {
        $inputStream = [System.IO.File]::OpenRead($part.FullName)
        try { $inputStream.CopyTo($stream) } finally { $inputStream.Dispose() }
    }
} finally { $stream.Dispose() }
Write-Host "Reassembled: $destination"
