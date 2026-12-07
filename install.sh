#!/usr/bin/env bash
# Install the udev rule that lets your browser (WebHID) talk to Keychron keyboards.
set -euo pipefail
cd "$(dirname "$0")"
sudo install -m 0644 71-keychron.rules /etc/udev/rules.d/71-keychron.rules
sudo udevadm control --reload-rules
sudo udevadm trigger --subsystem-match=hidraw
echo "Installed. Unplug and replug the keyboard, then open the Keychron Launcher in a Chromium-based browser."
