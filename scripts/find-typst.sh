# Sets $typst to the pinned Typst binary installed by scripts/setup.sh (or
# scripts/setup.ps1 for Git Bash), or to Typst on PATH with a warning if its
# version differs. Source this file: source "$(dirname "$0")/find-typst.sh"
scripts_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
version="$(grep '^version=' "$scripts_dir/typst.lock" | cut -d= -f2)"
typst="$scripts_dir/../.tools/typst-$version/typst"
[ -x "$typst.exe" ] && typst="$typst.exe"  # Git Bash on Windows after setup.ps1
if [ ! -x "$typst" ]; then
  if ! typst="$(command -v typst)"; then
    echo "Typst not found. Run scripts/setup.sh or install Typst $version." >&2
    exit 1
  fi
  installed="$("$typst" --version | cut -d' ' -f2)"
  if [ "$installed" != "$version" ]; then
    echo "warning: using Typst $installed from PATH; this template is tested with $version (scripts/setup.sh)." >&2
  fi
fi
