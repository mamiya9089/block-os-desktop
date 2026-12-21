# block OS Desktop Local Storage and Sync Specification

## 1. Principle

Desktop Edition is local-first. The computer's internal storage is the primary place for the operating system, installed applications, user files, settings, and supported service data. Online services provide synchronization and shared access; they do not replace local storage.

## 2. Local data categories

| Data | Primary location |
|---|---|
| Operating system | Internal system drive |
| Installed applications | Local system/application storage |
| User documents and downloads | Local user home directory |
| Photos and videos | Local user-selected folders |
| Desktop and application settings | Local user configuration |
| b-social cached and authored content | Local application data, synchronized when online |
| b-messenger conversation history and queued messages | Local application data, synchronized when online |
| b-search history and preferences | Local application data |
| Service authentication tokens | Protected local credential storage where available |

The exact filesystem paths and database technology are implementation decisions.

## 3. Offline behavior

- User files remain available without a network connection.
- Locally installed applications should launch offline unless they inherently require a network service.
- b-search should retain local search history and clearly indicate that live web search requires connectivity.
- b-social and b-messenger should show locally available data while offline.
- Actions that can safely be queued may be synchronized after reconnection.
- The UI must distinguish locally saved, queued, synchronized, and failed items.

## 4. Synchronization

Desktop Edition must synchronize supported data with the shared block OS services when online.

Synchronization requirements:
- Use the same b-ID identity as Web Edition.
- Avoid duplicate records when retrying queued operations.
- Define conflict handling for edits made on multiple devices.
- Do not silently discard local changes.
- Show meaningful sync errors and provide retry behavior.
- Provide controls to manage offline data and local cache size.

Conflict resolution policy must be defined per data type before production use. Do not assume that a simple last-write-wins rule is safe for every kind of data.

## 5. User control and privacy

- Users must be able to inspect and delete local app data where appropriate.
- Deleting local cached data must not silently delete cloud data.
- Deleting cloud data must clearly explain whether local copies remain.
- Protect user data with normal per-user filesystem permissions.
- Use the operating system's credential storage for secrets when available.
- Offer full-disk encryption during installation where supported, without making it mandatory for the first prototype.
- Never store plaintext passwords in application configuration files.

## 6. Storage management

Settings should show:
- Total and available disk space
- System usage
- Application usage
- User-file usage
- Offline service data/cache usage

The system should warn before low disk space affects updates or application operation. Users should be able to clear regenerable caches without deleting their original files.

## 7. Small-drive target

The first test Acer is expected to use a 64 GB SSD and 4 GB RAM. This is a compatibility target, not a promise that every future feature will fit. Keep the base installation compact, avoid bundling large optional runtimes, and allow optional components to be installed later.

The OS must reserve adequate free space for updates, logs, temporary files, and user data. A 64 GB drive is small, so release documentation must state the actual measured installed size and recommended free space.

## 8. Implementation status

This is a design specification. Local database, filesystem layout, sync engine, encryption integration, and storage UI are not implemented yet.
