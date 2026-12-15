# Updating Arch Linux

🇬🇧 English · 🇫🇷 [Français](mise-a-jour.md)

Step-by-step guide for this ZenBook (also shown by **Super+F3**, in French). Arch is a
« rolling » distribution: updates arrive continuously, there is no big release to wait for.

## When?

- [ ] **About once a week** (every two weeks is fine too).
      Do not let several months go by: the bigger the jump, the riskier it is.
- [ ] **Charger plugged in**: a power cut in the middle of an update is the worst case.
- [ ] **Time ahead of you**: not right before you need the PC for something important.

## 1. Before

- [ ] Save your work and **close Firefox, VS Code, Discord** (an app updated while it runs
      may misbehave until it is restarted).
- [ ] **snapper snapshots** are automatic: snap-pac takes one right before and one right
      after each update. For an extra marker with a clear name (optional):

```
sudo snapper create -d "before update"
```

## 2. Update

```
maj
```

- [ ] `maj` first shows the **Arch news**: if there are any, read them fully before answering
      « O ». Some require a command before or after the update.
      They are also on https://archlinux.org/news/
- [ ] During the update, **read the questions**: the default answer (capital letter,
      `[Y/n]`) is almost always fine. If unsure about « Remove … ? » or a conflict, answer
      **n** and ask for help.
- [ ] **Never interrupt** an update in progress (no Ctrl+C, no shutdown).
- [ ] The « momoisay … not in AUR » message is normal (local package from `pkgbuilds/`).

Without `maj`: `yay` (everything, AUR included) or `sudo pacman -Syu` (official repositories only).

> ⚠️ **Golden rule: never a partial upgrade.** Never run `sudo pacman -Sy` alone, nor
> `sudo pacman -Sy package`. Always update everything first, then install.

## 3. After

- [ ] Check that the update's **pre** and **post** snapshots exist:

```
sudo snapper list | tail -4
```

- [ ] **Reboot** if `maj` asks for it (kernel updated). Also do it after an update of
      `systemd`, `mesa`, `hyprland` or `quickshell` (Super+² → Reboot).
- [ ] After rebooting, check the Hyprland config (nothing should be printed):

```
hyprctl configerrors
```

- [ ] **.pacnew** files reported by `maj`: a new version of a config file that pacman did not
      overwrite. Do not ignore them or delete them blindly: compare them with the current
      file (ask for help if needed):

```
sudo diff /etc/file /etc/file.pacnew
```

- [ ] Dependencies no longer needed (orphans): list them, and only remove them if the list
      contains nothing useful:

```
pacman -Qdtq
sudo pacman -Rns $(pacman -Qdtq)
```

- [ ] **Do not empty the package cache** (`pacman -Scc`): it keeps the old versions that make
      rolling back possible. Space is not an issue (476 GB disk).

## 4. If something stops working

**Hyprland no longer starts or shows errors**

- [ ] **Ctrl+Alt+F2**: rescue console. Log in (username + password).
- [ ] Errors of the current boot:

```
journalctl -b -p err
```

- [ ] Run `claude` in the console to get help.

**Go back to the state before the update**

- [ ] Find the update's **pre / post** pair (« Pre # » column of the post line):

```
sudo snapper list
```

- [ ] Undo the changes between them (replace 41 and 42 with the right numbers), then reboot:

```
sudo snapper undochange 41..42
reboot
```

- [ ] ⚠️ **If the kernel (`linux`) was part of the update**: `/boot` is not in the snapshots,
      it keeps the new kernel. Before rebooting, reinstall the old kernel from the cache
      (pick the second-to-last version in the list):

```
ls /var/cache/pacman/pkg/linux-[0-9]*.pkg.tar.zst
sudo pacman -U /var/cache/pacman/pkg/linux-VERSION-x86_64.pkg.tar.zst
```

**The PC does not boot at all**

- [ ] Boot from an **Arch install USB stick** (prepare it in advance:
      https://archlinux.org/download/) and ask for help: from the stick, the installed system
      can be repaired.
