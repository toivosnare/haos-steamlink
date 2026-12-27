#!/usr/bin/env bash
set -euo pipefail

OPTIONS_FILE="/data/options.json"
VT="1"
AUTO_RESTART="true"
RENDER_DRIVER="opengles2"
EXTRA_ARGS=""

if [[ -f "$OPTIONS_FILE" ]]; then
  VT="$(jq -r '.vt // 1' "$OPTIONS_FILE")"
  AUTO_RESTART="$(jq -r 'if .auto_restart == null then true else .auto_restart end' "$OPTIONS_FILE")"
  RENDER_DRIVER="$(jq -r '.render_driver // "opengles2"' "$OPTIONS_FILE")"
  EXTRA_ARGS="$(jq -r '.extra_args // ""' "$OPTIONS_FILE")"
fi

# Persist Steam Link settings and pairing keys in /data
APP_DATA_DIR="/data/steamlink"

export LANG="C.UTF-8"
export LC_ALL="C.UTF-8"
export HOME="/data/home"
export XDG_CONFIG_HOME="${APP_DATA_DIR}/config"
export XDG_DATA_HOME="${APP_DATA_DIR}/data"
export XDG_CACHE_HOME="${APP_DATA_DIR}/cache"
export XDG_RUNTIME_DIR="/tmp/runtime-root"
export XDG_DATA_DIRS="/app/share:/usr/share"
export PATH="/app/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
export LD_LIBRARY_PATH="/app/lib"
export QT_PLUGIN_PATH="/app/lib/plugins"
export QT_QPA_PLATFORM="wayland"
export SDL_VIDEO_DRIVER="wayland"
if [[ -n "$RENDER_DRIVER" && "$RENDER_DRIVER" != "auto" ]]; then
  export SDL_RENDER_DRIVER="$RENDER_DRIVER"
fi
export SDL_GAMECONTROLLERCONFIG_FILE="${XDG_DATA_HOME}/Valve Corporation/SteamLink/controller_map.txt"
export LIBSEAT_BACKEND="seatd"
export WLR_LIBINPUT_NO_DEVICES="1"
export XCURSOR_THEME="DMZ-White"
export XCURSOR_SIZE="24"

mkdir -p "$HOME" "$XDG_CONFIG_HOME" "$XDG_DATA_HOME" "$XDG_CACHE_HOME" "$XDG_RUNTIME_DIR"
chmod 700 "$XDG_RUNTIME_DIR"

# Switch to the configured virtual terminal if available
chvt "$VT" 2>/dev/null || true

STEAMLINK_CMD="/app/bin/steamlink"
if [[ -n "$EXTRA_ARGS" ]]; then
  STEAMLINK_CMD="${STEAMLINK_CMD} ${EXTRA_ARGS}"
fi

APP_PID=""
STOPPING=0

cleanup() {
  STOPPING=1
  echo "[steamlink] Shutting down..."
  [[ -n "$APP_PID" ]] && kill "$APP_PID" 2>/dev/null || true
  wait 2>/dev/null || true
  exit 0
}
trap cleanup SIGTERM SIGINT

while [[ "$STOPPING" -eq 0 ]]; do
  echo "[steamlink] Launching Steam Link under labwc (vt${VT})..."
  set +e
  seatd-launch -- dbus-run-session -- labwc -S "$STEAMLINK_CMD" &
  APP_PID=$!
  wait "$APP_PID"
  EXIT_CODE=$?
  APP_PID=""
  set -e

  if [[ "$STOPPING" -ne 0 ]]; then
    break
  fi

  echo "[steamlink] Steam Link exited with code ${EXIT_CODE}."
  if [[ "$AUTO_RESTART" != "true" ]]; then
    break
  fi
  echo "[steamlink] Restarting in 3 seconds..."
  sleep 3
done

cleanup
