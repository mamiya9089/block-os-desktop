# block OS Desktop ISO and Installation Specification

## 1. Distribution

The planned release artifact is a bootable ISO image named similar to:

`block-os-desktop-<version>-x86_64.iso`

The ISO is intended to be published through GitHub Releases after it can be built and tested reproducibly.

## 2. USB installation workflow

1. Download the ISO from the official project release.
2. Write the ISO to a USB flash drive using a trusted image-writing utility.
3. Boot the target PC from the USB device using its firmware boot menu.
4. Select the live environment or installer.
5. Test basic hardware support in the live environment.
6. Start the installer and select the target drive and installation options.
7. Confirm destructive disk operations before writing changes.
8. Install the operating system and bootloader.
9. Restart and remove the USB drive when instructed.

Writing an ISO to USB normally erases the USB drive. The installer must also clearly identify the target disk and warn before erasing or repartitioning it.

## 3. Live USB

A live environment is planned so users can check display, keyboard, storage, network, and basic usability before installing. Persistence on the USB drive is not required for the first prototype.

## 4. Installer requirements

- Clear language and accessible controls.
- Identify disks by model, size, and device path where possible.
- Never select or erase a disk without explicit user confirmation.
- Explain that installation can erase existing data.
- Support a simple guided installation first.
- Report installation errors and preserve logs for troubleshooting.
- Install a bootloader compatible with the selected firmware mode and target hardware.

## 5. Boot splash

Use the supplied block OS startup image as specified in COMMON_SPEC.md. Keep the artwork centered on black and preserve its proportions.

## 6. Hardware scope

- First target architecture: x86-64.
- Test candidates include an Acer PC with 4 GB RAM and planned 64 GB SSD, plus a desktop with Intel Core i5-6500T.
- Exact CPU model of the Acer and other hardware details remain unknown.
- Apple Silicon and ARM builds are outside the initial x86-64 target.

## 7. Release checks

Before publishing an installable ISO:
- Build from documented source and dependencies.
- Verify ISO integrity with a published checksum.
- Test USB boot on target hardware.
- Test live session hardware basics.
- Test install to a spare or safely backed-up drive.
- Test first boot, networking, shutdown, and update behavior.
- Publish known limitations and minimum requirements.

## 8. Implementation status

No bootable ISO or installer is available yet. This document is the planned installation workflow, not evidence of a working installer.
