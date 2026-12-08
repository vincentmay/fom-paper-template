# Converts one page of a PDF to SVG with Typst. PDF/A builds cannot embed PDF
# files, but SVG keeps a logo or a flattened form as vector graphics.
# Form fields are not converted: flatten filled forms first (docs/user-guide.de.md).
#   scripts/pdf-to-svg.ps1 private/fom-logo.pdf                writes private/fom-logo.svg
#   scripts/pdf-to-svg.ps1 private/declaration.pdf -Page 2     writes private/declaration-2.svg
#   scripts/pdf-to-svg.ps1 in.pdf -Output out.svg              custom output, relative to the current directory
param(
    [Parameter(Mandatory)][string]$Path,
    [int]$Page = 1,
    [string]$Output
)
$ErrorActionPreference = 'Stop'
. "$PSScriptRoot/find-typst.ps1"

$file = Get-Item -LiteralPath $Path
if (-not $Output) {
    $suffix = if ($Page -gt 1) { "-$Page" } else { '' }
    $Output = Join-Path $file.DirectoryName "$($file.BaseName)$suffix.svg"
}
$Output = [IO.Path]::GetFullPath([IO.Path]::Combine((Get-Location).Path, $Output))

# The page is placed at its own size without margins or background. The file
# name is passed as input to avoid quoting and encoding issues on stdin.
$source = '#set page(width: auto, height: auto, margin: 0pt, fill: none)' + "`n" +
    '#image("/" + sys.inputs.file, page: int(sys.inputs.page))'
$source | & $typst compile --root $file.DirectoryName --input "file=$($file.Name)" --input "page=$Page" - $Output
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
Write-Host "SVG written to $Output" -ForegroundColor Green
