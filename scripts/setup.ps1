# Installs the Typst version pinned in scripts/typst.lock into .tools/.
# Needs no administrator rights. Usage: powershell -ExecutionPolicy Bypass -File scripts/setup.ps1
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'  # much faster Invoke-WebRequest in Windows PowerShell 5.1
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$root = Split-Path $PSScriptRoot -Parent
$lockLines = Get-Content (Join-Path $PSScriptRoot 'typst.lock') | Where-Object { $_ -match '^[^#].*=' }
$lock = ConvertFrom-StringData ($lockLines -join "`n")
$version = $lock['version']

$arch = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'aarch64' } else { 'x86_64' }
$asset = "typst-$arch-pc-windows-msvc.zip"
$target = Join-Path $root ".tools/typst-$version"
$exe = Join-Path $target 'typst.exe'

if (Test-Path $exe) {
    Write-Host "Typst $version is already installed: $exe"
    exit 0
}

$temp = Join-Path ([IO.Path]::GetTempPath()) ([IO.Path]::GetRandomFileName())
New-Item -ItemType Directory -Path $temp | Out-Null
try {
    $zip = Join-Path $temp $asset
    $url = "https://github.com/typst/typst/releases/download/v$version/$asset"
    Write-Host "Downloading $url"
    Invoke-WebRequest -Uri $url -OutFile $zip -UseBasicParsing

    $actual = (Get-FileHash -Algorithm SHA256 $zip).Hash.ToLowerInvariant()
    if ($actual -ne $lock[$asset]) {
        throw "Checksum mismatch for ${asset}: expected $($lock[$asset]), got $actual"
    }

    Expand-Archive -Path $zip -DestinationPath $temp
    New-Item -ItemType Directory -Force -Path $target | Out-Null
    Copy-Item (Join-Path $temp "typst-$arch-pc-windows-msvc/typst.exe") $exe
    Write-Host "Installed Typst $version to $exe"
}
finally {
    Remove-Item -Recurse -Force $temp
}
