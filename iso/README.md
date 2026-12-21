# First block OS Desktop Live ISO prototype

This directory contains the first reproducible Debian Live build scaffold for block OS Desktop.

> Status: build configuration only. The ISO has not yet been built or hardware-tested. This prototype is a minimal graphical live session, not the finished block OS desktop and not yet an SSD installer.

## Build host

Use a Debian 13 (Trixie) amd64 machine or VM with internet access and at least:
- 2 CPU cores
- 4 GB RAM (8 GB recommended for building)
- 25 GB free working space

Install the build tools:

```sh
sudo apt update
sudo apt install --yes live-build debootstrap squashfs-tools xorriso
```

## Configure and build

From the repository root:

```sh
cd iso
sudo bash ./configure.sh
sudo bash ./build.sh
```

The resulting hybrid ISO is created in the `iso/` working directory. The exact filename is printed by the build script.

To remove generated build output before a clean rebuild:

```sh
sudo lb clean --purge
```

This removes generated build artifacts in this directory. Keep any ISO you want to preserve somewhere outside `iso/` first.

## Test order

1. Boot the ISO in a virtual machine using UEFI.
2. Confirm the live desktop, Japanese keyboard/font rendering, network, and storage detection.
3. Test USB boot on a spare PC.
4. Record ISO size and idle RAM use.
5. Do not install to a disk yet: the installer is not included in this first prototype.

## Safety

The first prototype is a live environment only. It does not automatically partition or format internal disks. Do not add an installer or disk-writing automation until the target-disk selection and destructive-operation confirmation requirements in `docs/INSTALLATION_SPEC.md` and `docs/SSD_INSTALLATION_REQUIREMENTS.md` have been implemented and tested.
