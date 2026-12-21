# Web Edition and Desktop Edition Differences

## 1. Principle

The editions share the same product identity and user-facing specifications. They differ in their platform integration and implementation.

## 2. Platform comparison

| Area | Web Edition | Desktop Edition |
|---|---|---|
| Runtime | Browser | Linux |
| UI | HTML, CSS, JavaScript | Block OS desktop shell; technology not yet selected |
| Files | Browser file APIs and browser-managed storage | Local Linux filesystem |
| User data | Browser storage and connected services | Local-first storage with service synchronization |
| Applications | Web apps; `.bapp` packages (Web-only) | Block OS apps and Linux applications |
| Settings | Browser-managed storage | Local user configuration and system settings |
| Network | Browser networking APIs | Linux networking services |
| Process management | Browser-managed | Linux process and service management |
| Startup | Browser tab or installed PWA | Bootable PC operating system |
| Installation | Web deployment | Installer ISO written to USB, then installed to internal storage |
| Permissions | Browser permission model | Linux user and system permission model |

## 3. Shared across both editions

- Product identity, visual design, and interaction patterns
- Application names, catalog, and user-facing workflows
- Settings categories and option semantics
- b-ID, b-social, b-messenger, and b-search service identities
- Branding, icons, themes, wallpapers, and shared visual assets

## 4. Desktop-specific capabilities

- Full local filesystem access under normal Linux permission rules
- Local application installation and execution
- Local storage for user files, settings, and supported service data
- Offline access to locally available data
- Synchronization with online services when connected
- Boot, hardware, drivers, and system-level management

## 5. Compatibility rule

“Same” means equivalent user-visible design, names, options, and core behavior. It does not require identical source code or identical storage mechanisms.

Desktop Edition must not become a visually unrelated Linux desktop with only block OS branding applied.

## 6. Open technical decisions

- Linux base distribution and system package set
- Desktop shell implementation technology
- Display server and window management
- Local database and synchronization implementation
- Installer and live-ISO build system
- Final supported Linux application package formats
- Hardware support and minimum requirements
