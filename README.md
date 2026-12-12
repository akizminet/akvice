# akvice

Zero-dependency native **GTK4** (C11, Dark Mode HIG) Bluetooth device controller for Linux.

Only depends on `gtk4` (which already ships GLib, GIO/GDBus, Cairo, and Pango) — no `libadwaita`, no `bluez-libs`, no JSON libraries, no Electron/WebView runtime.

## Supported Devices

- **UGREEN HiTune Max5c** (JieLi AC697 / UG1 protocol)

## Features

- **Dual-transport control (automatic failover):**
  - **Linux Kernel RFCOMM (`AF_BLUETOOTH` / `BTPROTO_RFCOMM`, ch 1):** Primary low-latency control channel when Classic Bluetooth / A2DP is active, including real-time unsolicited hardware push updates (`85 86 87`).
  - **Native GDBus BLE GATT (`7777...` + `ae01`):** Automatic fallback when the headset is only reachable over BLE (e.g. another phone holds the Classic audio slot while Dual Link is off).
- **Noise Control:** `Noise Cancelling` / `Transparency` / `Off` + cancellation strength (`Adaptive`, `Deep`, `Medium`, `Light`).
- **Connected Devices & Dual Link:**
  - Toggle **Dual Link** (multipoint) directly from Linux.
  - View active connected slots (`UG1 0x0D`), connect/activate PC audio (BlueZ A2DP + WirePlumber default sink), and **disconnect other connected devices** individually.
- **Audio & Device Controls:** PipeWire volume/mute (`wpctl`), active codec & profile tags (`AAC`/`LDAC`/`SBC`, `A2DP`/`HFP`), battery level bar, voice prompt language (`English` / `Chinese` / `Tone`) & volume (`1–15`), Bluetooth disconnect, and BLE RCSP reboot/power-off.
- **Native GTK4 Dark Mode HIG:** `GtkHeaderBar`, `.boxed-list`, `.linked` toggle groups, `GtkRevealer`, GNOME symbolic icons, and `Esc` to dismiss.

## Build & Run

### Nix Flake

```bash
nix run github:akizminet/akvice
```

Or build locally:

```bash
nix build
./result/bin/akvice
```

### Standard Make (Linux + GTK 4)

```bash
make
./akvice
# Optional: specify device MAC manually
./akvice --mac XX:XX:XX:XX:XX:XX
```
