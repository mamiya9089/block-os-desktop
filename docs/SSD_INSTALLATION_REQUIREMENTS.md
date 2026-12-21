# block OS Desktop SSD Installation Requirements

## 1. Required installation outcome

The release ISO must support installing block OS Desktop onto an internal SSD (and, where supported, an internal HDD).

The USB drive is installation media. After a successful installation, the computer must boot block OS Desktop from the internal drive without needing the USB drive.

## 2. Expected user workflow

1. Download the official x86-64 ISO.
2. Write it to a USB flash drive. The USB writing process may erase the USB drive.
3. Boot the PC from the USB drive.
4. Start the live environment and check basic hardware support.
5. Open the installer.
6. Select the internal SSD as the installation target.
7. Review the target disk's model and capacity.
8. Review the proposed partition and formatting changes.
9. Confirm the installation only after understanding that existing data on the selected target may be erased.
10. Install the OS and bootloader to the selected internal drive.
11. Shut down or restart when prompted, remove the installer USB, and boot from the SSD.

## 3. Installer safety requirements

- Never assume that the first detected disk is the intended target.
- Show disk model, capacity, and device identity before installation.
- Make the selected target unmistakable.
- Do not format, repartition, or erase a disk until the user explicitly confirms.
- Clearly warn that selecting the wrong disk can destroy existing data.
- Abort safely if the target disk disappears or cannot be identified reliably.
- Keep installer logs available for troubleshooting.

## 4. Partitioning and boot

The installer must support the firmware boot mode used by the target PC (UEFI first; legacy BIOS support depends on the selected bootloader and base system).

The exact partition layout is not yet fixed. It must account for:
- Boot files and bootloader requirements
- Linux system files
- User data and application data
- Temporary space and future system updates
- Swap strategy appropriate for low-memory devices

For the initial 64 GB SSD target, avoid an unnecessarily complex partition layout. The installer should preserve enough free space for updates and user files. Final partition sizes must be based on measured system size and update requirements, not guessed in advance.

## 5. Post-install acceptance checks

An installation is not considered successful until:
- The system boots from the internal SSD with the USB removed.
- The desktop starts and basic input/display work.
- The system can identify the internal storage.
- A test file saved in the user's home directory remains after reboot.
- The system can shut down and restart normally.
- The installer did not modify any unselected disk.

## 6. Current status

This is a requirement document only. The installer, partitioning logic, bootloader integration, and ISO have not been implemented or tested yet.
