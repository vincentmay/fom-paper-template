#!/usr/bin/env bash
# Builds main.typ into a PDF and runs the document checks.
#   scripts/build.sh                     build/main.pdf, fails on errors and warnings
#   scripts/build.sh --watch             rebuild on every change (stop with Ctrl+C)
#   scripts/build.sh --output out.pdf    custom output path, relative to the current directory
#   scripts/build.sh --allow-warnings    do not fail on compiler warnings
set -euo pipefail
# Keep "/template/..." arguments intact in Git Bash on Windows.
export MSYS_NO_PATHCONV=1

output=
watch=false
allow_warnings=false
while [ $# -gt 0 ]; do
  case "$1" in
    --watch) watch=true ;;
    --allow-warnings) allow_warnings=true ;;
    --output) output="${2:?--output needs a file name}"; shift ;;
    *) echo "Unknown option: $1" >&2; exit 2 ;;
  esac
  shift
done

# The default output lives in the repository; a custom one is relative to the
# caller. `pwd -W` gives a Windows path in Git Bash, which typst.exe understands.
case "$output" in
  "" | /* | [A-Za-z]:*) ;;
  *) output="$(pwd -W 2> /dev/null || pwd)/$output" ;;
esac
cd "$(dirname "$0")/.."
output="${output:-build/main.pdf}"
source scripts/find-typst.sh

mkdir -p "$(dirname "$output")"
compile_args=(main.typ "$output" --pdf-standard a-2b)
if [ "$watch" = true ]; then
  exec "$typst" watch "${compile_args[@]}"
fi

diagnostics="$("$typst" compile "${compile_args[@]}" 2>&1)" || { echo "$diagnostics"; exit 1; }
[ -n "$diagnostics" ] && echo "$diagnostics"
if [ "$allow_warnings" = false ] && echo "$diagnostics" | grep -q '^warning:'; then
  echo "Build failed because of compiler warnings (use --allow-warnings to ignore)." >&2
  exit 1
fi

checks="$("$typst" eval --in main.typ --format yaml --input checks=/template/checks.typ 'import sys.inputs.checks: findings; findings()')"
findings="$(echo "$checks" | sed -n "s/^- //p" | sed "s/^'//; s/'$//")"
[ -n "$findings" ] && echo "$findings"
if echo "$findings" | grep -q '^error:'; then
  echo "Document checks failed." >&2
  exit 1
fi
echo "PDF written to $output"
