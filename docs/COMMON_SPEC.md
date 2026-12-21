# block OS Common Specification

## 1. Purpose

This document defines the user-facing features that must remain consistent between block OS Web Edition and block OS Desktop.

## 2. Shared user experience

The following elements are shared:

- Desktop layout and visual hierarchy
- Taskbar appearance and core behavior
- Window controls and basic window interactions
- Application names, icons, and user-facing workflows
- Settings categories, option names, and control behavior
- Branding, logos, iconography, and theme definitions

## 3. Application compatibility at the specification level

Both editions should provide the same applications with the same core purpose and recognizable workflows.

An application may use a different implementation on each edition. For example, a file manager may use browser file APIs on Web Edition and Linux filesystem APIs on Desktop Edition.

## 4. Application package formats

- `.bapp` is Web Edition-only for now.
- Desktop Edition must use Linux-compatible application packaging and installation rather than treating `.bapp` as its native package format.
- The exact Linux package format or formats are not selected yet. Candidates may include distribution packages or portable/containerized Linux application formats; the final choice must follow the selected Linux base and app delivery design.
- A shared app catalog or matching app experience does not imply a shared package file format.

## 5. Settings compatibility

Both editions should expose the same settings categories and equivalent options.

The underlying storage may differ:
- Web Edition may use browser storage and browser permissions.
- Desktop Edition may use system configuration files and Linux services.

A setting that depends on unavailable platform capabilities must be represented clearly rather than silently behaving differently.

## 6. Themes and visual assets

The Desktop Edition should reuse the existing Web Edition visual assets wherever practical, rather than creating duplicate replacements.

This includes:
- Default and selectable wallpapers
- Background images and other decorative graphics
- Logos, icons, and shared illustrations
- Theme definitions, colors, and visual tokens

The Web Edition assets are the preferred source of truth. The two wallpapers supplied for this project are designated as the Light-mode wallpaper and Dark-mode wallpaper, respectively. Keep one canonical copy where practical and package or convert assets for Desktop Edition as part of its build. Desktop Edition may adapt image sizing, cropping, scaling, or file formats for different screen sizes and display systems, but should preserve the original appearance. New Desktop-only assets should be created only when a platform feature genuinely requires them.

## 7. Startup screen

The user-provided black startup graphic featuring the white block OS logo and wordmark is the designated boot splash visual for Desktop Edition.

- Display it during system startup.
- Preserve the logo and wordmark proportions; do not redraw or replace the supplied artwork with a text approximation.
- Scale it cleanly for supported display resolutions while keeping it centered on a black background.
- The startup screen is separate from the Light and Dark desktop wallpapers.

## 8. Change policy

A user-facing change to a shared feature should be reviewed for both editions. If a feature cannot be supported on one edition, document the limitation and provide a consistent explanation in the UI.
