# block OS Desktop Update Specification

## 1. Update policy

block OS Desktop uses user-initiated updates.

- The system may notify the user that an update is available.
- The system must not automatically install an update.
- The system must not automatically restart to apply an update.
- The user must explicitly choose to download and install an update.

## 2. Settings interface

Add an **Updates** section to the Settings application with:

- Installed version
- Update channel (Stable, Beta, Developer; availability may vary by release)
- Last checked time
- **Check for updates** action
- Available version and release notes
- Download and installation progress
- **Download and install** action
- Restart prompt when a restart is required

## 3. User workflow

1. User opens Settings > Updates.
2. User selects **Check for updates**.
3. The updater retrieves release metadata.
4. If an update exists, show its version, release notes, size when known, and restart requirement.
5. User explicitly selects **Download and install**.
6. Verify the downloaded update's authenticity and integrity before applying it.
7. Apply the update using the system update mechanism.
8. If a restart is required, ask the user to restart. Do not restart without confirmation.

## 4. Safety and reliability requirements

- Use cryptographic signatures to authenticate update metadata and packages.
- Verify package hashes and signatures before installation.
- Never execute an update package merely because it was downloaded.
- Keep the current system recoverable until the new version is confirmed bootable.
- Provide rollback or recovery behavior for failed updates where supported by the system layout.
- Clearly report download, verification, installation, and reboot errors.
- Do not overwrite user data during a system update.

## 5. Update channels

- **Stable**: recommended release channel.
- **Beta**: pre-release testing channel.
- **Developer**: development builds; may be unstable.

Changing channels must be an explicit user action.

## 6. Implementation status

This document defines the intended behavior only. The updater, update server, package format, signing infrastructure, and rollback implementation have not yet been built or selected.
