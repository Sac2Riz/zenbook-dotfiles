<div align="center">

<h1>zenbook-dotfiles</h1>

<p>Arch Linux + Hyprland for the <b>ASUS ZenBook Flip 13 (UX362FA)</b>, French AZERTY keyboard</p>

<p><img src="https://img.shields.io/badge/HYPRLAND-0.57-667A82?style=flat&labelColor=101418" height="20" alt="Hyprland 0.57"></p>

<b><a href="#features">Features</a>  ·  <a href="#keybinds">Keybinds</a>  ·  <a href="#installation">Installation</a>  ·  <a href="#documentation">Documentation</a></b>

<p>🇬🇧 <b>English</b>  ·  🇫🇷 <a href="docs/README.fr.md">Français</a></p>

</div>

<img width="5376" height="3584" alt="Desktop screenshot" src="https://github.com/user-attachments/assets/a1b6fc01-c339-4206-9570-504acb307607" />

## Features

- **Hyprland** (Lua config) + **Quickshell**: launcher, notifications, lock screen, power menu, settings
- **waybar**: click Wi-Fi, Bluetooth or sound to open `wlctl`, `bluetui` or `wiremix` in a floating window
- **Colors follow the wallpaper**, and a **random wallpaper** from [`wallpapers/`](wallpapers) at each startup
- **greetd** login screen, auto lock / screen off / suspend (hypridle)
- **Terminal tools first**: yazi, wlctl, bluetui, wiremix, btop
- **AZERTY** keybindings and ZenBook Fn keys
- **btrfs + snapper** snapshots before and after each pacman, zram swap

## Keybinds

| Keybind | Action |
| --- | --- |
| `Super + T` | Terminal |
| `Super + D` | Application launcher |
| `Super + E` | File manager (yazi) |
| `Super + B` | Browser |
| `Super + Q` | Close window |
| `Super + F` | Fullscreen |
| `Super + Space` | Toggle floating window |
| `Super + & é " ' …` | Go to workspace 1, 2, 3, 4… |
| `Super + Shift + & é " ' …` | Move window to workspace |
| `Super + W` | Wallpaper picker |
| `Super + V` | Clipboard history |
| `Super + L` | Lock screen |
| `Super + ²` | Power menu |
| `Super + F1` / `F2` / `F3` | Keybindings / installed software / update guide |

<details>
<summary><b>More keybinds</b></summary>

<br>

| Keybind | Action |
| --- | --- |
| `Super + S` | Side panel |
| `Super + I` | Settings |
| `Super + C` | Notes and reminders |
| `Super + Shift + W` | Show / hide the bar |
| `Super + :` | Dark / light theme |
| `Super + Shift + C` | Color picker |
| `Super + O` | Window opacity |
| `Super + M` | Mute microphone |
| `Super + Shift + M` | Momoi (momoisay) |
| `Super + ← ↑ → ↓` | Focus window |
| `Super + Shift + ← ↑ → ↓` | Move window |
| `Super + Ctrl + ← ↑ → ↓` | Resize window |
| `Super + Ctrl` / `Super + Alt` (hold, slide on touchpad) | Move / resize window |
| `Super + mouse wheel` | Zoom in / out |
| `Print` / `Shift + Print` | Screenshot (full screen / area) |
| `Fn + F7` | Keyboard backlight |

Full list: [keybinds.md](docs/keybinds.md).

</details>

## Installation

New to Linux? Follow the **[step-by-step install guide](https://sac2riz.github.io/zenbook-install-guide/)** (English and French, from the USB stick to the desktop).

```bash
git clone https://github.com/Sac2Riz/zenbook-dotfiles.git ~/dotfiles
cd ~/dotfiles
./pre-install.sh     # fstab, snapper + snap-pac, zram
./install.sh         # packages, config symlinks, services
./post-install.sh    # wallpapers, default apps, keyring, login screen
```

Then reboot, log in, and run `gh auth login` if you use GitHub.

> [!important]
> **Do not move `~/dotfiles`**: every file in `~/.config` is a symbolic link into it.

<details>
<summary><b>Arch Linux base install (before the scripts)</b></summary>

<br>

- UEFI, a bootloader such as systemd-boot, a user in the `wheel` group, NetworkManager enabled.
- **btrfs** with the subvolumes `@` → `/`, `@home` → `/home`, `@log` → `/var/log`,
  `@pkg` → `/var/cache/pacman/pkg`, `@snapshots` → `/.snapshots`.
- Packages (pacstrap):

```bash
base linux linux-firmware intel-ucode btrfs-progs sudo nano man-db networkmanager git \
mesa vulkan-intel intel-media-driver sof-firmware intel-gpu-tools
```

</details>

## Documentation

[Keybinds](docs/keybinds.md)  ·  [Installed software](docs/packages.md)  ·  [Updating Arch](docs/updating.md)  ·  [Change log](docs/changes.md)

## Credits

- [**43PR/dotfiles**](https://github.com/43PR/dotfiles): the base of this configuration (MIT).
- [**cooxeo/waybar-config**](https://github.com/cooxeo/waybar-config): the waybar configuration.

MIT license, see [LICENSE](LICENSE).
