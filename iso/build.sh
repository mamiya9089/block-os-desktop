#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [[ "$(id -u)" -ne 0 ]]; then
  echo "Run this script with sudo: sudo bash ./build.sh" >&2
  exit 1
fi

command -v lb >/dev/null 2>&1 || {
  echo "live-build is missing. See iso/README.md." >&2
  exit 1
}

if [[ ! -f config/binary ]]; then
  echo "Live-build configuration not found. Run: sudo bash ./configure.sh" >&2
  exit 1
fi

echo "Building the block OS Desktop live ISO for Debian Trixie amd64..."
lb build

shopt -s nullglob
images=( *.iso )
if (( ${#images[@]} == 0 )); then
  echo "Build finished but no ISO file was found. Check the live-build output above." >&2
  exit 1
fi

printf '\nISO artifact(s):\n'
for image in "${images[@]}"; do
  ls -lh -- "$image"
  sha256sum -- "$image"
done
