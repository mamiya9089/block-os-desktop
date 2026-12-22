# block OS Desktop offline installer

## Intended experience

The USB is installation media, not the normal operating system drive. The machine boots the USB into a graphical setup session. Calamares is launched automatically so the user sees the installer first, similar to a Windows setup workflow.

The ISO is intended to contain the complete live system and all packages required for the base installation. A normal installation must not require an internet connection. Network access is optional and can be used later for updates or online services.

## Target disk selection and safety

The installer must let the user choose an internal SATA/NVMe SSD or HDD. It must show at least model, capacity, and device identifier. Removable installer media must not be offered as a normal target. Any erase/partition operation must show the exact selected disk and require a separate confirmation. Never assume the first disk is the target.

## Current implementation

- Calamares and Debian's Calamares settings package are included in the live package list.
- The graphical session attempts to launch Calamares automatically.
- Debian Installer live components are enabled in the ISO configuration as a fallback path.
- A GitHub Actions workflow builds an ISO artifact and SHA256 checksum when ISO sources change or when manually dispatched.

## Not yet verified

This is an experimental build configuration, not a released or validated installer. The ISO build itself, Calamares startup, offline package availability, disk detection, UEFI boot, and installation to a physical SSD/HDD must all pass tests before the media is used to erase a drive. The current settings package still carries Debian's installer branding; block OS installer branding and a fully customized setup flow remain future work.
