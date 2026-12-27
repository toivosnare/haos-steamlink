# Steam Link

Run Valve's Steam Link client directly on your Home Assistant OS host's local HDMI display (`amd64`).

Uses `labwc` (Wayland), VAAPI hardware video decoding, and PulseAudio HDMI output. Steam Link and its patched Qt 6 libraries are bundled at build time; only pairing keys and settings are stored in `/data/steamlink`.
