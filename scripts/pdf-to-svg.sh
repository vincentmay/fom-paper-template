#!/usr/bin/env bash
# Converts one page of a PDF to SVG with Typst. PDF/A builds cannot embed PDF
# files, but SVG keeps a logo or a flattened form as vector graphics.
# Form fields are not converted: flatten filled forms first (docs/user-guide.de.md).
#   scripts/pdf-to-svg.sh private/fom-logo.pdf                 writes private/fom-logo.svg
#   scripts/pdf-to-svg.sh private/declaration.pdf --page 2     writes private/declaration-2.svg
#   scripts/pdf-to-svg.sh in.pdf --output out.svg              custom output, relative to the current directory
set -euo pipefail
export MSYS_NO_PATHCONV=1

input=
page=1
output=
while [ $# -gt 0 ]; do
  case "$1" in
    --page) page="${2:?--page needs a number}"; shift ;;
    --output) output="${2:?--output needs a file name}"; shift ;;
    -*) echo "Unknown option: $1" >&2; exit 2 ;;
    *) input="$1" ;;
  esac
  shift
done
[ -n "$input" ] || { echo "Usage: scripts/pdf-to-svg.sh file.pdf [--page N] [--output file.svg]" >&2; exit 2; }
[ -f "$input" ] || { echo "File not found: $input" >&2; exit 1; }
source "$(dirname "$0")/find-typst.sh"

if [ -z "$output" ]; then
  suffix=
  [ "$page" -gt 1 ] && suffix="-$page"
  output="${input%.*}$suffix.svg"
fi
# `pwd -W` gives a Windows path in Git Bash, which typst.exe understands.
dir="$(cd "$(dirname "$input")" && (pwd -W 2> /dev/null || pwd))"

# The page is placed at its own size without margins or background. The file
# name is passed as input to avoid quoting issues.
printf '%s\n' '#set page(width: auto, height: auto, margin: 0pt, fill: none)' \
  '#image("/" + sys.inputs.file, page: int(sys.inputs.page))' |
  "$typst" compile --root "$dir" --input "file=$(basename "$input")" --input "page=$page" - "$output"
echo "SVG written to $output"
