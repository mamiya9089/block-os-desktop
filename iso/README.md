# block OS Desktop ISO

This repository contains the experimental ISO build configuration for block OS Desktop, based on Debian 13 (Trixie) amd64.

## Build

The ISO can be built in a Debian 13 environment:

```sh
sudo apt update
sudo apt install --yes live-build debootstrap squashfs-tools xorriso grub-pc-bin grub-efi-amd64-bin mtools dosfstools isolinux syslinux-common
cd iso
sudo bash ./configure.sh
sudo bash ./build.sh
```

A GitHub Actions workflow also builds the ISO when files under `iso/` change, or when manually started from the Actions tab. The resulting ISO and `SHA256SUMS` are uploaded as a workflow artifact.

## Installer design

The USB is intended to boot directly into a graphical installer session. Calamares is launched automatically, and the ISO is designed to contain the base system and packages needed for an offline installation to a user-selected SSD or HDD.

See [docs/INSTALLER_DESIGN.md](../docs/INSTALLER_DESIGN.md) for disk selection, offline installation, and safety requirements.

## Important status

This is an experimental build, **not a tested release**. A successful CI build only proves that an ISO file was produced. It does not prove that the installer boots, that every package is available offline, or that installation works on the Acer. Do not erase or install to the target SSD until the ISO has been tested in a virtual machine and then on the target PC with a spare or backed-up disk.


The hosted build runs on the Ubuntu runner directly (not inside a nested container), because live-build needs mount privileges for its chroot stages.
