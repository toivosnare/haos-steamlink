# Steam Link for Home Assistant OS

Home Assistant OS App repository providing a lightweight **Steam Link** receiver (`x86_64` / `amd64`) that runs directly on the local HDMI display using `labwc` (Wayland) with hardware-accelerated VAAPI video decoding and HDMI audio.

## Installation

### From GitHub (Recommended)

1. In Home Assistant, go to **Settings → Apps → App Store**.
2. Open the **⋮** menu (top right) and click **Repositories**.
3. Paste this repository's GitHub URL and click **Add**.
4. Find **Steam Link** in the App Store and click **Install**.
5. On the app's **Info** tab, turn **Protection mode** **OFF** (required for `full_access` to `/dev/dri`, `/dev/tty`, and USB/Bluetooth controllers).
6. Click **Start**.

### Local Development Install

Copy the [`steamlink/`](steamlink/) directory to `/local_apps/steamlink/` on your HAOS host, reload the App Store, and install **Steam Link** from **Local apps**.

## Included Apps

- **[Steam Link](steamlink/DOCS.md)**: Runs Valve's Linux Steam Link client on the local HDMI display (`amd64`).
