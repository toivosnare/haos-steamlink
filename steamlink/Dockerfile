FROM debian:trixie-slim AS steamlink-builder

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    flatpak \
    && rm -rf /var/lib/apt/lists/*

# Fetch Steam Link (includes Valve's patched Qt 6.9) and only its base runtime
# (skipping GL/Mesa/locales) so we can copy the matching libicu and libxkbcommon
# alongside /app.
RUN flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo \
    && flatpak install --system --no-related -y --noninteractive flathub com.valvesoftware.SteamLink \
    && cp -a /var/lib/flatpak/app/com.valvesoftware.SteamLink/current/active/files /app \
    && RUNTIME_REF="$(awk -F= '/^runtime=/{print $2; exit}' /var/lib/flatpak/app/com.valvesoftware.SteamLink/current/active/metadata)" \
    && cp -a "/var/lib/flatpak/runtime/${RUNTIME_REF}/active/files/lib/x86_64-linux-gnu"/libicu*.so.* /app/lib/ \
    && cp -a "/var/lib/flatpak/runtime/${RUNTIME_REF}/active/files/lib/x86_64-linux-gnu"/libxkbcommon*.so.* /app/lib/

FROM debian:trixie-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    dbus-x11 \
    dmz-cursor-theme \
    fonts-dejavu-core \
    intel-media-va-driver \
    jq \
    kbd \
    labwc \
    libgl1-mesa-dri \
    libgles2 \
    libglx0 \
    libjpeg62-turbo \
    libopengl0 \
    libopus0 \
    libpcre2-16-0 \
    libpulse0 \
    libusb-1.0-0 \
    libva-drm2 \
    libvdpau1 \
    libvulkan1 \
    libwayland-cursor0 \
    libwayland-egl1 \
    mesa-va-drivers \
    mesa-vulkan-drivers \
    seatd \
    && rm -rf /var/lib/apt/lists/*

COPY --from=steamlink-builder /app /app
COPY run.sh /run.sh
RUN chmod +x /run.sh

CMD [ "/run.sh" ]
