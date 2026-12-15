# zenbook-dotfiles

🇬🇧 **English** · 🇫🇷 [Français](docs/README.fr.md)

<img width="5376" height="3584" alt="Desktop screenshot" src="https://github.com/user-attachments/assets/a1b6fc01-c339-4206-9570-504acb307607" />

Arch Linux desktop configuration for the **ASUS ZenBook Flip 13 (UX362FA)**: Hyprland + Quickshell + waybar,
French AZERTY keyboard, terminal tools first, tuned for battery life.

Built on [**43PR/dotfiles**](https://github.com/43PR/dotfiles), with the bar from [**cooxeo/waybar-config**](https://github.com/cooxeo/waybar-config).

Every change made on top of them is documented in [changes.md](docs/changes.md).

## Documentation

| | English | Français |
|---|---|---|
| All keybindings (same as **Super+F1**) | [keybinds.md](docs/keybinds.md) | [raccourcis.md](docs/raccourcis.md) |
| Installed software, what it does, where it comes from (same as **Super+F2**) | [packages.md](docs/packages.md) | [logiciels.md](docs/logiciels.md) |
| Log of every change, with the reason and the files involved | [changes.md](docs/changes.md) | [modifications.md](docs/modifications.md) |

The keybinding and software lists are **generated automatically** before each commit (git hook
`.githooks/pre-commit` → `aide/generer-docs.sh`): the Hyprland keybindings are read from the config itself,
so the documentation always matches the machine.

## What it looks like

- **Hyprland** (Lua config) with the 43PR animations, sounds and theme.
- **Quickshell** for the launcher (Super+D), notifications and their panel, lock screen, power menu,
  wallpaper picker (Super+W) and settings (Super+I). Its own bar is hidden.
- **waybar** at the top (cooxeo config): click Wi-Fi → `wlctl`, Bluetooth → `bluetui`, sound → `wiremix`,
  each in a floating, centered kitty window; the bell shows the notification count and opens the
  Quickshell panel; the logo opens the power menu.
- **Colors follow the wallpaper** (matugen): kitty, GTK, Quickshell and waybar.
- **Random wallpaper at each startup**, picked from the [`wallpapers/`](wallpapers) folder.
- **Login screen**: greetd + tuigreet, then Hyprland; the GNOME keyring (GitHub token) is unlocked by the
  login password.
- **Lock screen** (Quickshell) shows the blurred wallpaper. Auto sleep (hypridle): lock at 15 min, screen
  off at 30 min, suspend at 1 h.
- **Terminal tools**: yazi (files, Super+E), wlctl (Wi-Fi), bluetui (Bluetooth), wiremix (sound),
  btop; VS Code, Firefox, Discord.
- **French AZERTY**: workspaces on the top row without Shift (Super+&, Super+é…), Caps Lock also gives
  the digits, ZenBook Fn keys (volume, brightness, keyboard backlight).
- **Cheat sheets in the terminal**: `raccourcis` (Super+F1) and `outils` (Super+F2), with live search.
- **System**: btrfs + snapper snapshots before/after each pacman (snap-pac), zram swap.

## Installation

### 1. Arch Linux base install

Install Arch Linux as usual (UEFI, a bootloader such as systemd-boot), with:

- **btrfs** on the root partition, with the subvolumes `@` → `/`, `@home` → `/home`, `@log` → `/var/log`,
  `@pkg` → `/var/cache/pacman/pkg`, `@snapshots` → `/.snapshots`
  (mount options: `noatime,compress=zstd:3,ssd,discard=async,space_cache=v2`);
- these packages (pacstrap):

```sh
base linux linux-firmware intel-ucode btrfs-progs sudo nano man-db networkmanager git \
mesa vulkan-intel intel-media-driver sof-firmware intel-gpu-tools
```

- a user in the `wheel` group (sudo), NetworkManager enabled.

### 2. This configuration

```sh
git clone https://github.com/Sac2Riz/zenbook-dotfiles.git ~/dotfiles
cd ~/dotfiles
./pre-install.sh     # fstab (no subvolid=), snapper + snap-pac, zram
./install.sh         # 43PR installer: packages.txt (AUR included), config symlinks, services
./post-install.sh    # links, wallpapers, settings, default apps, keyring, greetd login screen
```

Then reboot, log in on the tuigreet screen, and in the session:

```sh
gh auth login        # GitHub.com, HTTPS, browser: the token goes to the encrypted keyring
gh auth status       # must show « (keyring) »
```

Both scripts explain and confirm every system step (sudo) and can be run again safely: each step first
checks whether it is already done. Their messages are in French.

> **Never move `~/dotfiles`**: every file in `~/.config` is a symbolic link into it.

## Wallpapers

Put your images (jpg, png, webp) in [`wallpapers/`](wallpapers). `~/Pictures/Wallpapers` is a link to this
folder, so they appear in the picker (Super+W), and one of them is chosen at random at each startup (the
colors follow). Videos and GIFs are not used, to save battery. Keep in mind that this repository is public:
only add images you are allowed to share.

## Making changes

Since `~/.config` points into `~/dotfiles`, editing the configuration edits the repository. Then:

```sh
cd ~/dotfiles
git add -A && git commit -m "…"   # the hook regenerates the keybinding and software lists
git push
```

- Files outside `~/.config` (in `/etc`) are copied into [`system/`](system), with their real path.
- A new package to keep goes into `packages.txt` (« Ajouts personnels » section).
- A new reinstall step goes into `pre-install.sh` or `post-install.sh`.
- Every change is logged in both `docs/modifications.md` and `docs/changes.md`.

## Privacy

No secret is stored here: the GitHub token lives in the GNOME keyring (`.config/gh/` is ignored by git),
and no Wi-Fi name or password is ever written in the repository.

## Credits

- [**43PR/dotfiles**](https://github.com/43PR/dotfiles) by 43PR: the base of this configuration
  (Hyprland, Quickshell, theme, installer), MIT license.
- [**cooxeo/waybar-config**](https://github.com/cooxeo/waybar-config) by cooxeo: the waybar configuration
  (adapted: clicks, notification icon, colors).
- And the projects they rely on: Hyprland, Quickshell, waybar, matugen, awww, kitty, yazi, wlctl, bluetui,
  wiremix, greetd/tuigreet…

## License

MIT, see [LICENSE](LICENSE) (original copyright 43PR; changes by Sac2Riz).
