# block OS Common Specification

## 1. Purpose

This document defines the user-facing experience that must remain consistent between block OS Web Edition and block OS Desktop.

## 2. Non-negotiable product rule

block OS Desktop is not a separate product redesign. It is the Linux desktop edition of the same block OS.

The Desktop Edition must preserve the Web Edition's:
- Desktop layout and visual hierarchy
- Taskbar appearance and core behavior
- Window controls and basic window interactions
- Application names, icons, and recognizable workflows
- Settings categories, option names, and equivalent behavior
- Branding, logos, iconography, and theme definitions
- Light and Dark appearance modes

Do not remove or redesign shared features merely to make the Linux implementation easier. If a platform limitation genuinely prevents equivalent behavior, document it and explain it clearly in the UI.

## 3. Shared applications and services

Both editions should provide the same block OS service identities and equivalent core workflows:
- b-ID
- b-social
- b-messenger
- b-search

Other Web Edition applications should also be carried over according to the shared app catalog. The implementation may be native, web-based, or hybrid on Desktop Edition, but the user-facing experience should remain recognizable.

## 4. Platform-specific implementation

An application may use different low-level mechanisms on each edition. For example:
- Web Edition may use browser storage and browser file APIs.
- Desktop Edition may use the local filesystem, Linux services, and native application integration.

Equivalent user-facing behavior is the goal; identical source code is not required.

## 5. Application package formats

- `.bapp` is Web Edition-only for now.
- Desktop Edition must use Linux-compatible application packaging and installation.
- The exact supported formats depend on the selected Linux base and must be tested before release.

## 6. Themes and visual assets

Desktop Edition should reuse the existing Web Edition assets wherever practical:
- Default and selectable wallpapers
- Backgrounds and decorative graphics
- Logos, icons, and shared illustrations
- Theme definitions, colors, and visual tokens

The Web Edition assets are the preferred source of truth. The two wallpapers supplied for this project are designated Light-mode and Dark-mode wallpapers, respectively. The user-provided black startup graphic with the white block OS logo and wordmark is the designated boot splash.

Preserve supplied artwork. Scaling, cropping, packaging, and format conversion may be adapted for different displays, but do not redraw or replace the artwork without approval. The actual image files still need to be added to the repository before they can be included in a build.

## 7. Local-first desktop behavior

Desktop Edition is a real installed desktop OS, not a browser-only environment:
- User files and downloads are stored on the computer.
- Installed applications reside on local storage.
- App settings and supported service data are stored locally.
- Online services synchronize with their servers when connected.
- Local files remain accessible without an internet connection.

See [Storage Specification](STORAGE_SPEC.md) and [Services Specification](SERVICES_SPEC.md).

## 8. Change policy

A user-facing change to a shared feature must be reviewed against both editions. Maintain consistent names, terminology, icons, and workflows.
