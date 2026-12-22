# Login and Session Specification

## Goals

- Use b-ID as the initial sign-in identity for block OS Desktop.
- Keep the signed-in b-ID session active until the user explicitly logs out.
- Do not require the user to sign in with b-ID every time the display wakes from sleep.
- Provide a separate local password lock when waking from sleep.

## Sign-in

1. On first setup, the user signs in with b-ID.
2. After successful authentication, block OS opens the desktop.
3. The b-ID session remains associated with the local user until explicit logout or a security-driven session revocation.
4. Store refresh/session credentials in the operating system's protected credential storage. Never store the user's plaintext password.
5. b-ID sign-in requires network access unless a separately designed, previously authenticated offline mode is available.

## Sleep and screen lock

- The user can configure a local screen-lock password/PIN.
- When the PC enters sleep, the session is locked.
- On wake, show the block OS lock screen and request the local unlock credential.
- Successful unlock resumes the same desktop session, open windows, and signed-in b-ID account.
- Waking from sleep must not trigger a full b-ID sign-out or require a fresh b-ID network authentication.
- The user can choose whether the screen locks immediately on sleep; the secure default is to lock.
- The lock screen must not reveal private notifications or message contents before unlock.

## Explicit logout

- Selecting **ログアウト** ends the local desktop session and clears its active session state.
- The next sign-in requires b-ID authentication.
- Logging out must not delete the user's locally stored documents or synced cloud data.
- Provide a separate **シャットダウン** and **再起動** action; these are not equivalent to logout.

## Security and implementation notes

- Use the Linux session manager / display manager and a native lock-screen mechanism for actual authentication. A web-only overlay is not a security boundary.
- Keep local unlock credentials separate from b-ID credentials.
- Protect credential material using OS permissions and an appropriate secret-storage mechanism.
- Support administrator recovery/reset procedures without exposing stored passwords.
- Handle expired or revoked b-ID sessions gracefully when network access is available.
- Clearly distinguish **ロック**, **スリープ**, **ログアウト**, **再起動**, and **シャットダウン** in the UI.

## Status

This document defines intended behavior. It does not mean the login screen, lock screen, credential storage, or b-ID integration has been implemented or tested.
