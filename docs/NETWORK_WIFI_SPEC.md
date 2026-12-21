# Wi-Fi and Network Support

## User experience

Wi-Fi is a first-class feature of block OS Desktop. The desktop shell must provide a network status indicator in the taskbar/system tray and a simple network panel that supports:
- Scan and display available wireless networks.
- Connect to a selected network with a password when required.
- Show connection state and signal strength.
- Disconnect and reconnect.
- Forget a saved network.
- Show wired Ethernet status in the same panel.
- Indicate airplane mode / radio disabled state where hardware supports it.
- Never display saved Wi-Fi passwords in plain text.

## Linux implementation

Use NetworkManager as the single network configuration service. Use its D-Bus API for integration with the native desktop shell; do not create a competing network manager.

Use the standard NetworkManager applet as a temporary prototype UI if needed. The final block OS panel should match the Web Edition's visual language.

Include:
- NetworkManager
- wpa_supplicant
- wireless-regdb
- iw
- rfkill

## Firmware

Wi-Fi support depends on the actual adapter chipset and its kernel driver. The initial ISO should include common Debian firmware packages:
- firmware-iwlwifi (Intel)
- firmware-realtek (Realtek)
- firmware-brcm80211 (Broadcom/Cypress)
- firmware-atheros (Qualcomm/Atheros)
- firmware-misc-nonfree (additional firmware files)

These packages improve coverage but do not guarantee that every wireless chipset is supported. The exact Acer PC Wi-Fi adapter model is currently unknown, so physical compatibility remains unverified.

Debian 13 separates distributable non-free firmware into the `non-free-firmware` archive component. The live-build configuration must keep this component enabled so packages can be resolved and security updates can be received.

## Offline installation and recovery

- The live ISO should include the firmware packages above so Wi-Fi can work before installation when supported.
- The installed system must retain the same firmware packages.
- If no Wi-Fi adapter is detected, show a useful diagnostic and allow Ethernet or USB-tethered connectivity as a fallback where supported.
- Do not require internet access to reach the desktop or use local applications.
- Saved network profiles remain local to the computer and are protected by the system's normal permissions/secret storage.

## Acceptance tests

- Detect a supported internal Wi-Fi adapter.
- Detect a supported USB Wi-Fi adapter.
- Scan and display nearby SSIDs.
- Connect to WPA2-Personal; test WPA3-Personal where the adapter and access point support it.
- Reconnect after reboot.
- Disable and re-enable the radio.
- Confirm no password is shown in the UI or ordinary logs.
- Test Ethernet fallback.
- Test the live ISO and the installed SSD system separately.

## Current limitation

No Wi-Fi hardware has yet been tested. Do not claim universal adapter compatibility until the target machines' chipsets have been identified and tested.
