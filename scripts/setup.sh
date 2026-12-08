#!/usr/bin/env bash
# Installs the Typst version pinned in scripts/typst.lock into .tools/.
# Usage: scripts/setup.sh   (Linux and macOS; needs curl, tar with xz support)
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
lock="$root/scripts/typst.lock"
lock_value() { grep "^$1=" "$lock" | cut -d= -f2; }

version="$(lock_value version)"
case "$(uname -s)-$(uname -m)" in
  Linux-x86_64) triple=x86_64-unknown-linux-musl ;;
  Linux-aarch64 | Linux-arm64) triple=aarch64-unknown-linux-musl ;;
  Darwin-x86_64) triple=x86_64-apple-darwin ;;
  Darwin-arm64) triple=aarch64-apple-darwin ;;
  *) echo "Unsupported platform $(uname -s)-$(uname -m); install Typst $version manually." >&2; exit 1 ;;
esac
asset="typst-$triple.tar.xz"
target="$root/.tools/typst-$version"

if [ -x "$target/typst" ]; then
  echo "Typst $version is already installed: $target/typst"
  exit 0
fi

temp="$(mktemp -d)"
trap 'rm -rf "$temp"' EXIT
url="https://github.com/typst/typst/releases/download/v$version/$asset"
echo "Downloading $url"
curl --fail --location --silent --show-error --output "$temp/$asset" "$url"

if command -v sha256sum > /dev/null; then
  actual="$(sha256sum "$temp/$asset" | cut -d' ' -f1)"
else
  actual="$(shasum -a 256 "$temp/$asset" | cut -d' ' -f1)"
fi
expected="$(lock_value "$asset")"
if [ "$actual" != "$expected" ]; then
  echo "Checksum mismatch for $asset: expected $expected, got $actual" >&2
  exit 1
fi

tar -xJf "$temp/$asset" -C "$temp"
mkdir -p "$target"
cp "$temp/typst-$triple/typst" "$target/typst"
echo "Installed Typst $version to $target/typst"
