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

# Ubuntu's packaged live-build currently looks for Contents-amd64.gz at the
# distribution root, while Debian publishes it under each component (main/).
# Patch both parent and target mirror paths before lb build.
LIVE_BUILD_LINUX_IMAGE="/usr/lib/live/build/lb_chroot_linux-image"
if [[ -f "$LIVE_BUILD_LINUX_IMAGE" ]]; then
  sed -i \
    -e 's#${LB_PARENT_MIRROR_CHROOT}/dists/${LB_PARENT_DISTRIBUTION}/Contents-${LB_ARCHITECTURES}.gz#${LB_PARENT_MIRROR_CHROOT}/dists/${LB_PARENT_DISTRIBUTION}/main/Contents-${LB_ARCHITECTURES}.gz#g' \
    -e 's#${LB_MIRROR_CHROOT}/dists/${LB_DISTRIBUTION}/Contents-${LB_ARCHITECTURES}.gz#${LB_MIRROR_CHROOT}/dists/${LB_DISTRIBUTION}/main/Contents-${LB_ARCHITECTURES}.gz#g' \
    "$LIVE_BUILD_LINUX_IMAGE"
  if grep -Fq '/dists/${LB_PARENT_DISTRIBUTION}/Contents-${LB_ARCHITECTURES}.gz' "$LIVE_BUILD_LINUX_IMAGE"; then
    echo "Could not patch live-build Contents index path." >&2
    exit 1
  fi
else
  echo "live-build helper not found: $LIVE_BUILD_LINUX_IMAGE" >&2
  exit 1
fi

# live-build on Ubuntu 24.04 still generates the obsolete trixie/updates
# security suite. Disable its generated entry and provide Debian 13's
# current trixie-security suite explicitly via config/archives.
# Explicitly select the systemd backend so live-build does not generate
# live-config-sysvinit alongside systemd-sysv.
lb config \
  --mode debian \
  --distribution trixie \
  --architectures amd64 \
  --initsystem systemd \
  --binary-images iso-hybrid \
  --archive-areas "main contrib non-free non-free-firmware" \
  --security false \
  --debian-installer live \
  --bootappend-live "boot=live components username=blockos hostname=block-os locales=ja_JP.UTF-8 keyboard-layouts=jp" \
  --iso-application "block OS Desktop" \
  --iso-publisher "block OS Project" \
  --iso-volume "BLOCK_OS_DESKTOP"

echo "Configuration generated. Next run: sudo bash ./build.sh"
