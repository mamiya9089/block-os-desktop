# block OS Desktop Build Architecture

## 1. Initial platform decisions

| Area | Initial decision | Reason |
|---|---|---|
| Distribution base | Debian 13 stable (Trixie), amd64 | Stable Debian package ecosystem and broad x86-64 hardware support |
| Init/service manager | systemd | Native Debian default and broad service compatibility |
| Live ISO builder | Debian live-build | Debian-maintained tooling for repeatable live-system configurations |
| Live session | Minimal X11/Wayland session selected after hardware tests | Avoid a full heavyweight desktop environment |
| Installer | Calamares, subject to destructive-operation safety review | Graphical installer suitable for a live session |
| Bootloader | GRUB; UEFI first, legacy BIOS where practical | Broad PC compatibility |
| Desktop UI reuse | Reuse Web Edition HTML/CSS/JavaScript wherever practical | Preserve the same block OS experience |
| Native desktop wrapper | Tauri 2 with WebKitGTK is the leading prototype candidate, not yet validated | Avoid bundling a separate Chromium runtime as Electron commonly does |
| Package base | APT and Debian packages | Native Debian package management |
| First physical test target | Intel Core i5-6500T desktop | User-selected primary development and validation machine |

These are initial engineering decisions, not a claim that the ISO or desktop shell already exists. The i5-6500T machine's RAM, storage, and graphics details still need to be recorded. Any component that fails hardware or feature tests can be reconsidered before release.

## 2. ISO build pipeline

The first build should be intentionally small and testable:

1. Maintain the ISO configuration and package lists in this repository.
2. Use Debian live-build to assemble an amd64 live filesystem and bootable hybrid ISO.
3. Include only the kernel, firmware required for target hardware, system services, display stack, minimal session, diagnostics, and installer.
4. Boot the ISO in a virtual machine first.
5. Test the same ISO from USB on the i5-6500T physical PC.
6. Record build inputs, package versions, ISO size, checksums, boot results, RAM use, and installed disk use.

The build must be reproducible from documented configuration. Do not hand-edit a finished ISO as the normal release process.

## 3. Live and installed system

The live USB is a test and installation environment. It must not silently write to internal disks.

The installed system must:
- Install to a user-selected internal SSD or HDD.
- Install its bootloader to the intended boot target.
- Boot independently after the USB is removed.
- Keep operating system files, applications, settings, and user data on internal storage.
- Preserve user files and settings across restarts.
- Clearly separate live-session temporary data from installed-system data.

## 4. Storage baseline

The initial target drive capacity has not yet been confirmed. Do not promise that a particular SSD size will fit until the actual installed image, update staging space, recovery strategy, and user-data allowance have been measured.

Use a simple initial partition layout:
- EFI System Partition on UEFI systems.
- Root filesystem for the operating system and installed applications.
- User data stored under the normal Linux home-directory structure initially.

A separate home partition is not required for the first prototype; revisit only if it provides a concrete recovery or upgrade benefit. Swap should be configured based on the actual RAM in the i5-6500T test machine and measured workload.

## 5. Installer safety gates

- Identify disks by model, capacity, and stable device identity.
- Require explicit confirmation before formatting or repartitioning.
- Never default to erasing the first detected disk.
- Provide a clear warning that the selected disk's existing data may be erased.
- Stop if the target disk changes or becomes ambiguous.
- Test UEFI first; test legacy BIOS only where the hardware and boot configuration support it.

## 6. Initial acceptance gates

The first ISO is only a prototype until all of these pass:
- Boots in a VM in UEFI mode.
- Boots from USB on the Intel Core i5-6500T physical PC.
- Live session detects keyboard, display, network, and internal storage.
- Installer can target the intended internal SSD.
- Installed system boots with USB removed.
- User-created test file persists after reboot.
- No unselected disk is modified.
- Actual idle RAM, ISO size, installed size, and free space are recorded.

## 7. Current status

This document records the intended architecture. No ISO, installer, bootloader configuration, or native desktop shell has been built or validated yet.
