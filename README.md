# block OS Desktop

Linux-based desktop edition of the block OS project.

## Project direction

block OS Desktop is developed as a separate edition from block OS Web Edition. Both editions share the same user-facing design and product specifications, while using platform-specific implementations underneath.

## Shared specifications

- Same desktop visual design and interaction model
- Same application names, core features, and user-facing behavior
- Same settings categories, options, and workflows
- Shared branding, icons, theme definitions, wallpapers, and visual assets (reuse the Web Edition assets wherever practical)

## Edition-specific implementations

- Web Edition: HTML, CSS, JavaScript, and browser APIs
- Desktop Edition: Linux system services, native filesystem access, desktop application integration, and Linux-compatible app packages

The `.bapp` format is reserved for Web Edition for now. Desktop Edition will use Linux-compatible application package formats; the exact format is still an open architecture decision.

The Desktop Edition should reuse the Web Edition's existing wallpapers and visual assets wherever practical. Image scaling, cropping, and packaging may be adapted for Linux displays, but the visual design should remain consistent.

The shared specification does not require the internal code or storage mechanisms to be identical.

## Current status

Planning and architecture stage. No bootable image or desktop implementation is available yet.

See [Common Specification](docs/COMMON_SPEC.md) and [Edition Differences](docs/EDITION_DIFFERENCES.md).
