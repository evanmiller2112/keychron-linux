# Keychron Launcher on Linux

Use the [Keychron Launcher](https://launcher.keychron.com) (keymap, RGB and macro configuration) from Linux.

## The problem

The Launcher uses **WebHID**. On Linux, a keyboard's `/dev/hidraw*` nodes are owned by root with
mode `0600` by default, so the browser can't open them and the Launcher stays on its
"not connected" page.

## The fix

A udev rule that gives the logged-in user access (via `uaccess`) to hidraw devices from
vendor ID `3434` (Keychron). It covers every Keychron keyboard, not just one model.

## Install

```bash
git clone <this repo>
cd <repo>
./install.sh
```

Then:

1. Unplug the keyboard and plug it back in. Use a USB cable; the Launcher is most reliable over USB.
2. Open a **Chromium-based** browser (Chrome, Chromium, Brave, Edge). Firefox doesn't support WebHID.
3. Go to <https://launcher.keychron.com>, click **Connect**, and pick your keyboard.

### Manual install

```bash
sudo cp 71-keychron.rules /etc/udev/rules.d/
sudo udevadm control --reload-rules
sudo udevadm trigger --subsystem-match=hidraw
```

## Check that it worked

```bash
for h in /sys/class/hidraw/hidraw*; do
  grep -qiE 'HID_ID=.*:00003434:' "$h/device/uevent" || continue
  n=$(basename "$h"); echo "$n: $(stat -c '%a %U' /dev/$n)"; getfacl -p "/dev/$n" | grep '^user:'
done
```

You should see mode `660` and a `user:<you>:rw-` ACL entry.

## Tested on

- Bazzite 45 (Fedora 45 Kinoite base), kernel 7.3
- Chromium 158 (Flatpak `org.chromium.Chromium`)
- Keychron Q11 Ultra 8K (`3434:12b0`) over USB

## Notes

- **Flatpak browsers:** The Flatpak builds of Chromium have `devices=all` by default, so they work
  without extra steps. If another Flatpak browser can't see the keyboard, run
  `flatpak override --user --device=all <app-id>`.
- **Immutable distros:** On Bazzite, Silverblue and Kinoite, `/etc` is writable, so the rule stays
  after updates.

## Uninstall

```bash
./uninstall.sh
```
