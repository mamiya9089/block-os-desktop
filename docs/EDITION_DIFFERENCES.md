# Web Edition and Desktop Edition Differences

## 1. Principle

The editions share the same user-facing specifications, but they do not share the same operating-system implementation.

## 2. Platform comparison

| Area | Web Edition | Desktop Edition |
|---|---|---|
| Runtime | Browser | Linux |
| UI technology | HTML, CSS, JavaScript | To be selected; native or web-based shell |
| Files | Browser file APIs and permitted browser storage | Linux filesystem |
| Applications | Web applications; `.bapp` packages (Web-only for now) | Linux applications and block OS apps; Linux-compatible package formats |
| Settings storage | Browser-managed storage | System configuration and user settings |
| Network | Browser networking APIs | Linux networking services |
| Process management | Browser-managed | Linux process and service management |
| Startup | Browser tab or installed PWA | Bootable system on supported PC hardware |
| Permissions | Browser permission model | Linux user and system permission model |

## 3. Shared versus platform-specific

### Shared

- Appearance and interaction patterns
- Application catalog and user-facing workflows
- Settings categories and option semantics
- Branding, icons, theme definitions, wallpapers, and shared visual assets

### Platform-specific

- Boot process and system services
- Hardware and driver support
- Filesystem access and permissions
- Application packaging and execution (`.bapp` is Web Edition-only; Desktop Edition uses Linux-compatible formats)
- Network configuration and process management
- Persistence and platform permission handling
- Asset packaging and display adaptation (Desktop Edition reuses Web Edition wallpapers and shared visual assets where practical)

## 4. Important compatibility rule

“Same” means equivalent user-visible design, options, and core behavior. It does not mean identical source code, identical storage, or identical low-level mechanisms.

## 5. Open decisions

The following decisions remain open and must not be treated as finalized:

- Linux base distribution
- Desktop shell implementation technology
- Display server and window management approach
- Installer and live-ISO build system
- Exact Linux application package format(s) for Desktop Edition
- Exact hardware support targets
