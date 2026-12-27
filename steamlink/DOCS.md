# Home Assistant App: Steam Link

Runs Valve's Steam Link receiver on the local HDMI display of an `amd64` Home Assistant OS machine using `labwc` (Wayland) and VAAPI hardware video decoding.

## Setup

1. On the app's **Info** tab, disable **Protection mode** (required for `full_access` to `/dev/dri`, `/dev/tty`, and USB/Bluetooth input devices).
2. In **Configuration** (or **Settings → System → Hardware → Audio**), select your HDMI audio output device.
3. Click **Start**.

## Configuration

| Option | Default | Description |
| --- | --- | --- |
| `vt` | `1` | Virtual terminal (`1`–`12`) to switch to before launching `labwc`. |
| `auto_restart` | `true` | Automatically relaunch Steam Link if it exits. |
| `render_driver` | `opengles2` | SDL3 renderer backend (`opengles2`, `opengl`, `vulkan`, `software`, or `auto`). `opengles2` is the safest default on Intel GPUs; `vulkan` can be used on newer GPUs that support Vulkan video decode. |
| `extra_args` | `""` | Optional extra command-line arguments passed to `steamlink`. |

## Troubleshooting

- **Black screen or wrong output:** Check the **Log** tab for `labwc` / `wlroots` errors, or try changing `vt` in **Configuration** (e.g., `1` or `2`).
- **No audio over HDMI (or only internal speaker appears):** Open the app's **Configuration** tab (or **Settings → System → Hardware → Audio**) and select your HDMI audio output device. If only analog/internal audio appears, your audio card's PulseAudio profile is set to analog—check `ha audio info` via SSH and switch the card profile to HDMI, e.g.:
  `ha audio profile --card <card_name> --name output:hdmi-stereo`
- **Cursor invisible on a Windows host:** Windows hides its OS cursor when no physical mouse is attached, which causes Steam Remote Play to send `HideCursor`. Plug a mouse/wireless dongle into the Windows PC, or enable **Settings → Accessibility → Mouse → Mouse Keys** on Windows.
- **Keyboard/mouse ignored in a game launched from Big Picture:** Some games switch to controller-only mode when launched via Big Picture / Steam Input. In Steam Link, set **Settings → Streaming → Launch Mode** to **Desktop**, or disable Steam Input in the game's Steam properties on the host PC.
