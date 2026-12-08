# Sets $typst to the pinned Typst binary installed by scripts/setup.ps1, or to
# Typst on PATH with a warning if its version differs. Dot-source this file:
#   . "$PSScriptRoot/find-typst.ps1"
$version = ((Get-Content (Join-Path $PSScriptRoot 'typst.lock') | Where-Object { $_ -match '^version=' }) -split '=')[1]
$typst = Join-Path (Split-Path $PSScriptRoot -Parent) ".tools/typst-$version/typst.exe"
if (-not (Test-Path $typst)) {
    $command = Get-Command typst -ErrorAction SilentlyContinue
    if (-not $command) {
        Write-Error "Typst not found. Run scripts/setup.ps1 or install Typst $version (winget install Typst.Typst)."
    }
    $typst = $command.Source
    $installed = (& $typst --version) -replace '^typst (\S+).*', '$1'
    if ($installed -ne $version) {
        Write-Warning "Using Typst $installed from PATH; this template is tested with $version (scripts/setup.ps1)."
    }
}
