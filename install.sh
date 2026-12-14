#!/usr/bin/env bash
# Apply the Surface Laptop 7 sleep fixes on Omarchy (Snapdragon X Elite, arm64).
set -euo pipefail
cd "$(dirname "$0")"

board=$(cat /sys/class/dmi/id/board_name 2>/dev/null || true)
if [[ $board != "Microsoft Surface Laptop, 7th Edition" ]]; then
  echo "This is for the Surface Laptop 7 only (found: '${board:-unknown}'). Aborting." >&2
  exit 1
fi

sudo install -Dm644 ./*.rules -t /etc/udev/rules.d/

# Omarchy ships this file on the Surface Laptop 7 to block suspend/hibernate.
# Removing it turns sleep back on (the rules above are what make it work).
sudo rm -f /etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf

sudo udevadm control --reload
sudo udevadm trigger --subsystem-match=platform --action=change
echo "Done. Reboot, then test lid-close suspend and wake with the power button."
