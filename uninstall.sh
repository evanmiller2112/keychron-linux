#!/usr/bin/env bash
# Remove the Keychron udev rule.
set -euo pipefail
sudo rm -f /etc/udev/rules.d/71-keychron.rules
sudo udevadm control --reload-rules
sudo udevadm trigger --subsystem-match=hidraw
echo "Removed."
