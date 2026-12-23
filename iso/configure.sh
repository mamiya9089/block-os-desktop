#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [[ "$(id -u)" -ne 0 ]]; then
  echo "Run this script with sudo: sudo bash ./configure.sh" >&2
  exit 1
fi

command -v lb >/dev/null 2>&1 || {
  echo "live-build is missing. Install it with: sudo apt install live-build" >&2
  exit 1
}

lb config \
  --mode debian \
  --distribution trixie \
  --architectures amd64 \
  --binary-images iso-hybrid \
  --archive-areas "main contrib non-free non-free-firmware" \
  --mirror-binary-security "http://security.debian.org/debian-security" \
  --mirror-chroot-security "http://security.debian.org/debian-security" \
  --debian-installer live \
  --bootappend-live "boot=live components username=blockos hostname=block-os locales=ja_JP.UTF-8 keyboard-layouts=jp" \
  --iso-application "block OS Desktop" \
  --iso-publisher "block OS Project" \
  --iso-volume "BLOCK_OS_DESKTOP"

echo "Configuration generated. Next run: sudo bash ./build.sh"
