#!/usr/bin/env bash
set -euo pipefail

# Create the temporary live-session user used by the development ISO.
if ! id -u nullbyte >/dev/null 2>&1; then
  useradd --create-home --groups wheel --shell /usr/bin/fish nullbyte
fi

# Live ISO only: SDDM autologin is configured separately.
passwd --delete nullbyte

systemctl enable NetworkManager.service
systemctl enable sddm.service
