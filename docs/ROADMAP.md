# block OS Desktop Development Roadmap

This roadmap separates architecture, prototype, and release work. A phase is complete only after its acceptance checks pass.

## Phase 0 — Product and architecture definition
- [x] Establish that Desktop Edition must preserve the Web Edition's identity and user-facing experience.
- [x] Define x86-64 as the first target architecture.
- [x] Define local-first storage with online synchronization.
- [x] Include b-ID, b-social, b-messenger, and b-search in the shared service scope.
- [x] Define USB-based ISO installation as the intended distribution workflow.
- [x] Choose a minimal Linux distribution/base approach rather than building every userspace component from source.
- [x] Select Debian 13 stable (Trixie) amd64 as the initial base.
- [x] Select systemd, Debian live-build, Calamares (subject to safety review), and GRUB as initial platform components.
- [x] Require installation to an internal SSD or HDD, with the installed system booting without the installer USB.
- [x] Set the Intel Core i5-6500T desktop as the first physical development and validation target.
- [ ] Validate the proposed Tauri 2 + WebKitGTK shell on the i5-6500T target.
- [ ] Finalize display server/session and filesystem/swap details.
- [ ] Decide local database and sync conflict policies.

## Phase 1 — Minimal bootable foundation
- [ ] Create a reproducible Debian live-build environment.
- [ ] Build a minimal x86-64 live ISO that boots from USB.
- [ ] Boot to a basic block OS-branded session.
- [ ] Verify keyboard, display, storage, and network on the i5-6500T test machine.
- [ ] Record actual idle RAM, ISO size, and installed disk usage.
- [ ] Verify that the installer detects internal drives and clearly identifies the selected target.
- [ ] Install to an internal SSD and boot successfully after removing the USB.
- [ ] Verify that user data persists across shutdown and reboot.

## Phase 2 — Block OS desktop shell
- [ ] Prototype the Web Edition-inspired desktop, taskbar, app launcher, and window behavior.
- [ ] Validate HTML/CSS/JavaScript reuse in the native shell.
- [ ] Add Light and Dark themes.
- [ ] Integrate supplied wallpapers and boot splash assets.
- [ ] Implement settings structure and local preferences.
- [ ] Add local file manager and storage status.

## Phase 3 — Applications and services
- [ ] Implement shared app framework and application catalog.
- [ ] Implement b-search.
- [ ] Integrate b-ID.
- [ ] Integrate b-social with local persistence and sync.
- [ ] Integrate b-messenger with local persistence and sync.
- [ ] Add notifications and offline state indicators.
- [ ] Test Linux package installation and file associations.

## Phase 4 — Installer and updates
- [ ] Build USB-bootable installer ISO.
- [ ] Install to internal SSD safely, with explicit confirmation before any destructive disk operation.
- [ ] Implement manual update checks and user-confirmed installation.
- [ ] Add integrity verification and recovery strategy.

## Phase 5 — Release candidate
- [ ] Complete primary testing on the Intel Core i5-6500T desktop (RAM, storage, and graphics details to be recorded).
- [ ] Test offline and reconnection synchronization.
- [ ] Test storage pressure and update recovery.
- [ ] Publish measured system requirements, checksums, and known issues.
- [ ] Consider a separate low-spec compatibility pass after the primary target is stable.

## Current status

- [x] Import the current Web Edition 2.1.1 UI as the Desktop Edition's local UI baseline.
- [x] Preserve its desktop/home screen, taskbar, Start menu, window controls, included apps, themes, file manager, search, lock screen, and notification UI.
- [x] Add a manual GitHub Releases version check to Settings.
- [ ] Connect the local UI bundle to the Linux WebKit/native shell.
- [ ] Implement signed, user-confirmed installation of OS updates through the native package/update layer.
- [ ] Build and test the ISO.

The UI bundle is implemented in `desktop/ui/index.html`, but it is not yet connected to the live ISO session. The update checker currently detects and links to a newer GitHub Release; it does not install updates. The ISO has not been built or hardware-tested.
