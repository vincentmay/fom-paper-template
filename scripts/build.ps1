# Builds main.typ into a PDF and runs the document checks.
#   scripts/build.ps1                    build/main.pdf, fails on errors and warnings
#   scripts/build.ps1 -Watch             rebuild on every change (stop with Ctrl+C)
#   scripts/build.ps1 -Output out.pdf    custom output path, relative to the current directory
#   scripts/build.ps1 -AllowWarnings     do not fail on compiler warnings
param(
    [string]$Output,
    [switch]$Watch,
    [switch]$AllowWarnings
)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
# The default output lives in the repository; a custom one is relative to the caller.
$base = if ($Output) { (Get-Location).Path } else { $root }
if (-not $Output) { $Output = 'build/main.pdf' }
$Output = [IO.Path]::GetFullPath([IO.Path]::Combine($base, $Output))
Set-Location $root
. "$PSScriptRoot/find-typst.ps1"

$compileArgs = @('main.typ', $Output, '--pdf-standard', 'a-2b')
New-Item -ItemType Directory -Force -Path ([IO.Path]::GetDirectoryName($Output)) | Out-Null
if ($Watch) {
    & $typst watch @compileArgs
    exit $LASTEXITCODE
}

# Native tools write diagnostics to stderr; collect them as plain text.
# PowerShell wraps stderr lines in error records, whose text is the message.
function Invoke-Typst {
    $ErrorActionPreference = 'Continue'
    $lines = & $typst @args 2>&1 | ForEach-Object {
        if ($_ -is [System.Management.Automation.ErrorRecord]) { $_.Exception.Message } else { "$_" }
    }
    return [pscustomobject]@{ Lines = $lines; ExitCode = $LASTEXITCODE }
}

$compile = Invoke-Typst compile @compileArgs
$compile.Lines | Write-Host
if ($compile.ExitCode -ne 0) { exit $compile.ExitCode }
if (-not $AllowWarnings -and ($compile.Lines -match '^warning:')) {
    Write-Host 'Build failed because of compiler warnings (use -AllowWarnings to ignore).' -ForegroundColor Red
    exit 1
}

$checks = Invoke-Typst eval --in main.typ --format yaml --input checks=/template/checks.typ 'import sys.inputs.checks: findings; findings()'
if ($checks.ExitCode -ne 0) { $checks.Lines | Write-Host; exit $checks.ExitCode }
$findings = $checks.Lines | Where-Object { $_ -match '^- ' } | ForEach-Object { $_ -replace "^- '?|'$", '' }
$findings | Write-Host
if ($findings -match '^error:') {
    Write-Host 'Document checks failed.' -ForegroundColor Red
    exit 1
}
Write-Host "PDF written to $Output" -ForegroundColor Green
