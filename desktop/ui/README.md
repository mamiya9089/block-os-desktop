# Desktop Edition UI

This is the Desktop Edition's local UI bundle, initially based on the existing block OS Web Edition.

- Source repository: https://github.com/mamiya9089/block-os-web-Edition
- Source file: `index.html`
- Source blob at import: `0344b6bfb51a9d990e6aa4252d1fa127d1336c1e`
- Imported Web Edition UI version: `blockos-web-2.1.1`
- Desktop Edition prototype version: `0.1.0`

The UI preserves the Web Edition's desktop, taskbar, Start menu, draggable home icons, window controls, file manager, b-Search, notifications, lock screen, themes, and included apps. The current Web Edition app registry does not include Notes, Timer, or App Store; those are not reintroduced here.

## Desktop-specific update check

Settings includes a manual GitHub Releases check for this repository. It compares the latest release tag with the UI's current Desktop Edition version and opens the release page for the user to review.

This is deliberately a **check-and-notify prototype**, not a complete privileged system updater. It does not silently download, execute, replace files, or run package-manager commands. Applying OS updates must later be connected to a signed Debian package/repository or a reviewed native updater with explicit user confirmation.

## Source synchronization

When the Web Edition changes, review and import its latest UI changes into this bundle. Do not overwrite Desktop-specific update integration. Keep this copy local so the installed Desktop Edition works offline; online-only remote loading is not used.
