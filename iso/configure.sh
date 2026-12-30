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

chmod 0755 config/includes.chroot/usr/local/bin/block-os-local-server config/includes.chroot/usr/local/libexec/block-os-package-helper

# Ubuntu's packaged live-build may request Contents-amd64.gz from the
# distribution root. Debian publishes that index under each component.
# Patch every live-build helper that contains this URL, not just the
# linux-image helper (the same lookup can run during the binary stage).
LIVE_BUILD_DIR="/usr/lib/live/build"
if [[ ! -d "$LIVE_BUILD_DIR" ]]; then
  echo "live-build helper directory not found: $LIVE_BUILD_DIR" >&2
  exit 1
fi

while IFS= read -r -d '' helper; do
  sed -i \
    -e 's#${LB_PARENT_DISTRIBUTION}/Contents-#${LB_PARENT_DISTRIBUTION}/main/Contents-#g' \
    -e 's#${LB_DISTRIBUTION}/Contents-#${LB_DISTRIBUTION}/main/Contents-#g' \
    "$helper"
done < <(grep -RIlZ 'Contents-${LB_ARCHITECTURES}.gz' "$LIVE_BUILD_DIR" || true)

if grep -RIlE '/dists/${(LB_PARENT_)?DISTRIBUTION}/Contents-${LB_ARCHITECTURES}.gz' "$LIVE_BUILD_DIR"; then
  echo "Could not patch all live-build Contents index paths." >&2
  exit 1
fi

# live-build on Ubuntu 24.04 may generate the obsolete trixie/updates
# security suite. Disable its generated entry and provide Debian 13's
# current trixie-security suite explicitly via config/archives.
# Explicitly select the systemd backend so live-build does not generate
# live-config-sysvinit alongside systemd-sys.
# The legacy Debian Installer pulls obsolete installer packages (including
# old kernel/bootloader packages); block OS uses Calamares instead.
lb config \
  --mode debian \
  --distribution trixie \
  --architectures amd64 \
  --initsystem systemd \
  --binary-images iso-hybrid \
  --archive-areas "main contrib non-free non-free-firmware" \
  --security false \
  --debian-installer false \
  --bootappend-live "boot=live components username=blockos hostname=block-os locales=ja_JP.UTF-8 keyboard-layouts=jp" \
  --iso-application "block OS Desktop" \
  --iso-publisher "block OS Project" \
  --iso-volume "BLOCK_OS_DESKTOP"

echo "Configuration generated. Next run: sudo bash ./build.sh"
