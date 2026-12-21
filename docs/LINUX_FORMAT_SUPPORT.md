# Linux Application and File Format Support

## 1. Goal

block OS Desktop should support the major application package and executable formats commonly encountered on Linux. Support means more than recognizing a filename extension: the system should provide safe installation, launch, file association, and clear error handling where applicable.

This is a compatibility goal. It does not mean every format is installed or enabled by default.

## 2. Planned application package formats

| Format | Intended handling | Notes |
|---|---|---|
| `.deb` | Install through the system package manager | Debian-family package format; depends on the selected base distribution |
| `.rpm` | Support through a compatible package-management path where feasible | RPM-family package format; dependency compatibility must be checked |
| `.AppImage` | Launch as a portable application after user approval and required permission checks | Treat as executable content; do not silently run |
| `.flatpakref` | Open in the Flatpak installation flow | Requires Flatpak support and a trusted remote |
| `.flatpak` | Install through Flatpak where supported | Verify origin and permissions |
| `.snap` | Support only if the chosen Linux base and runtime include Snap support | Not assumed available on every Linux distribution |

## 3. Planned executable and runtime formats

| Format | Intended handling | Notes |
|---|---|---|
| `.jar` | Launch with a compatible Java runtime | Java runtime may need to be installed separately |
| `.sh` | Open in a script viewer/editor; allow execution only after explicit user action | Never auto-execute downloaded scripts |
| ELF binaries (often no extension) | Launch compatible Linux executables | Architecture, ABI, dependencies, and permissions must match |
| `.run` | Treat as an installer/executable; require explicit user approval | Inspect and explain before execution |
| `.bin` | Handle according to detected file type, not extension alone | May be data or executable content |

## 4. Related content formats

| Format | Intended handling |
|---|---|
| `.tar.gz`, `.tgz`, `.tar.xz`, `.tar.zst`, `.tar.bz2` | Archive extraction; do not execute contents automatically |
| `.zip`, `.7z` | Archive extraction |
| `. AppImage` | See AppImage handling above |
| `.desktop` | Desktop launcher definition; validate before adding to the application menu |

## 5. Minecraft and game-related examples

- Java Edition launchers and applications distributed as `.jar` should be launchable when a compatible Java runtime is installed.
- Linux game launchers distributed as supported Linux packages should use the relevant package installation flow.
- Game compatibility may additionally depend on graphics drivers, CPU architecture, runtime libraries, permissions, and external services.

## 6. Security and UX requirements

- Never run an executable or installer merely because the user opened or downloaded it.
- Show the file type, source where known, requested permissions, and intended action before installation or execution.
- Require explicit confirmation for scripts, installers, and executable binaries.
- Prefer trusted repositories and signed packages; verify signatures and checksums when available.
- Use the system package manager for system packages instead of unpacking them manually.
- Do not bypass package-manager dependency checks or system security controls.
- Make unsupported architecture, missing runtime, dependency, and permission errors understandable.
- File associations must distinguish opening/viewing from installing/executing.

## 7. Scope and implementation status

The formats above are planned targets, not a claim that they are implemented today. The final supported set depends on the selected Linux base distribution, package manager, architecture, and security design. The project should publish a tested compatibility list before release.
