# block OS Desktop

Linux-based desktop edition of the block OS project.

## Project principle

**block OS Desktop is the desktop edition of the same block OS product, not a separate redesign.** It must preserve the Web Edition's visual identity, app names, settings structure, core workflows, and recognizable behavior. Platform-specific internals may differ, but features should remain equivalent wherever practical.

## Core direction

- Target architecture: x86-64 for the first release.
- Distribution: a dedicated, bootable installer ISO.
- Installation: write the ISO to a USB drive, boot from it, and install to an internal drive.
- Live USB: planned, so hardware can be tested before installation.
- UI: a block OS-specific desktop shell; do not substitute an unrelated desktop environment as the final user experience.
- Lightweight operation is a priority, including support goals for low-memory PCs.
- The Linux base distribution and exact shell technology remain open decisions. Debian with a lightweight base is a candidate, not yet a final decision.

## Shared experience with Web Edition

- Same desktop layout, taskbar, window behavior, application names, and core workflows.
- Same settings categories and equivalent options.
- Same branding, logos, icons, themes, and Light/Dark wallpapers.
- Reuse supplied Web Edition visual assets wherever practical.
- The supplied black-and-white block OS logo graphic is the designated boot splash; preserve the artwork and aspect ratio.

## Desktop-specific capabilities

- Native filesystem access and local user files.
- Local installation and management of Linux applications.
- Local storage for app data, downloads, photos, videos, settings, and service caches.
- Local-first data for b-social and b-messenger, with synchronization to shared online services when connected.
- b-search with web search and URL navigation.
- User-controlled updates; never silently install or reboot.

## Services

The following services are part of the shared block OS ecosystem:

- **b-ID** — shared account and authentication.
- **b-social** — posts, videos, profiles, and channels.
- **b-messenger** — messaging, call-related features, and notifications.
- **b-search** — web search, URL navigation, and search history.

Web Edition and Desktop Edition should use the same service identities and compatible server-side data contracts. Desktop Edition additionally keeps supported user data on the local device and synchronizes it according to the relevant service rules.

Firebase is the current backend candidate based on the existing project. The exact service architecture, sync conflict rules, and any additional real-time communication/search infrastructure must be verified before implementation.

## Application formats

- `.bapp` remains Web Edition-only for now.
- Desktop Edition targets Linux-native formats such as DEB, RPM, AppImage, Flatpak, and other formats documented in [Linux Format Support](docs/LINUX_FORMAT_SUPPORT.md).
- The supported formats must be tested against the selected Linux base before release.

## Development test hardware

Known candidate systems:
- Acer PC: 4 GB RAM, planned 64 GB SSD replacement; exact CPU and other hardware are not yet confirmed.
- Desktop PC: Intel Core i5-6500T; memory, storage, and graphics details are not yet confirmed.

The Acer is a low-spec compatibility target. The i5-6500T desktop is an alternate development and test machine.

## Current status

**Early architecture and specification stage.** This repository is not yet a bootable OS. No installer ISO, finished desktop shell, or production service integration is available yet.

## Documentation

- [Common Specification](docs/COMMON_SPEC.md)
- [Edition Differences](docs/EDITION_DIFFERENCES.md)
- [Local Storage and Sync Specification](docs/STORAGE_SPEC.md)
- [Shared Services Specification](docs/SERVICES_SPEC.md)
- [ISO and Installation Specification](docs/INSTALLATION_SPEC.md)
- [Development Roadmap](docs/ROADMAP.md)
- [Update Specification](docs/UPDATE_SPEC.md)
- [Linux Format Support](docs/LINUX_FORMAT_SUPPORT.md)
