# block OS Shared Services Specification

## 1. Goal

block OS Web Edition and Desktop Edition must use the same service identities and compatible server-side data contracts. Desktop Edition adds local-first storage and synchronization.

## 2. Shared services

### b-ID
- Shared account identity across block OS services.
- Sign-in and sign-out.
- Secure token handling.
- Account profile and session management.
- Web and Desktop clients must not create separate identities for the same user.

### b-social
- Posts, video posts, profiles, and channels.
- Locally available content should remain accessible offline where it has been saved or cached.
- Supported offline actions may be queued and synchronized later.
- Media uploaded by the user should be stored locally until upload succeeds; the service may also keep its server-side copy.

### b-messenger
- Messaging and conversation history.
- Local persistence of supported message history.
- Queue outgoing messages while offline and send after reconnection.
- Clearly show pending, sent, delivered, and failed states when the service supports those states.
- Voice/video calling requires a real-time communication backend and network permissions; it must not be represented as available until implemented and tested.

### b-search
- Search the web by keyword.
- Open a URL entered by the user.
- Maintain local search history and preferences.
- Use a configurable search provider/API or a project-operated search backend.
- Do not scrape search result pages in ways that violate provider terms.
- Search provider, API credentials, privacy behavior, and rate limits must be selected before implementation.

## 3. Backend direction

Firebase is the current candidate because the existing block OS services have used Firebase. It is not yet a finalized production architecture.

Potential responsibilities:
- Firebase Authentication: b-ID authentication.
- Cloud Firestore: structured service data such as profiles, posts, and conversations.
- Cloud Storage: user-uploaded images and videos.
- Cloud Functions or another trusted backend: server-side validation, notifications, and privileged operations.

A separate real-time communication service may be needed for calls. b-search may need a separate search API or backend. Do not expose privileged server credentials in either client.

## 4. Client architecture

- Web Edition and Desktop Edition share API contracts, identity semantics, and data models.
- Each client may use a platform-specific storage adapter.
- Desktop Edition stores supported records locally and synchronizes them with the service backend.
- Authentication and authorization must be enforced by the server, not trusted solely to client-side checks.
- Offline queues must be retry-safe and must not duplicate operations.

## 5. Security and privacy

- Keep secrets and administrative credentials off client devices.
- Validate user permissions on trusted server-side code.
- Apply least-privilege database and storage rules.
- Protect authentication tokens using platform-appropriate secure storage.
- Provide clear sign-out behavior and explain what local data is retained or removed.
- Do not upload local files or contacts without an explicit user action and clear consent.

## 6. Implementation status

This document defines intended integration behavior only. Firebase project configuration, schema, security rules, sync engine, notification delivery, call infrastructure, and search provider are not yet verified or implemented.
