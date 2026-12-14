# Surface Laptop 7 sleep fixes for Omarchy

Config that got suspend working on a **Microsoft Surface Laptop, 7th Edition**
(Snapdragon X Elite / x1e80100, arm64) running [Omarchy](https://omarchy.org).
Tested on kernel `7.3.6-47-omarchy`.

## What's here

| File | Purpose |
|---|---|
| `70-surface-lid-no-wake.rules` | Lid-close suspend hung while the lid switch (`gpio-keys`) could wake the machine. Disables it as a wake source, so wake with the power button. Upstream: omacom/omarchy#22503. |
| `61-surface-laptop-7-usb-runtime-pm-local.rules` | Lets idle USB controllers and QMP PHYs runtime-suspend (local copy of omarchy-pkgs#5366). Remove once the package update lands. |
| `install.sh` | Installs the rules and deletes Omarchy's `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf`, which blocks all sleep on this model. |

## Use

```bash
git clone <this repo> && cd surface-laptop-7-omarchy-sleep
bash install.sh
```

The script refuses to run on any other model. To undo: delete the two rules
from `/etc/udev/rules.d/` and restore the sleep-disabled file.

No warranty; these are workarounds, so check upstream before relying on them.
