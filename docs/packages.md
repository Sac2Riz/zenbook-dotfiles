# Installed software

🇬🇧 [English](packages.md) · 🇫🇷 [Français](logiciels.md)

> Generated automatically by `aide/generer-docs.sh` (git pre-commit hook): do not edit by hand.

The software used directly on the ZenBook (29 of the 109 packages installed explicitly with `pacman -Qqe`): what it does, how to launch it and where it comes from. Same content as **Super+F2** (`outils` command). The 80 background packages and dependencies are folded at the end.

**Origin**: *43PR* = from the 43PR/dotfiles base; *personal addition* = added in `packages.txt` (« Ajouts personnels » section); *journal* = documented in [changes.md](changes.md); *AUR* = Arch User Repository (installed with yay); *local PKGBUILD* = built from `pkgbuilds/` by `post-install.sh` (not in any repository).

## Hyprland desktop

| Package | Origin | Command | Description |
|---|---|---|---|
| **hyprland** | 43PR | `Hyprland` | Wayland window manager: the desktop itself |
| **quickshell** | 43PR | `qs` | launcher, notifications, lock screen, settings (Super+I); its bar is hidden |
| **waybar** | personal addition | `waybar` | top bar (clicks: Wi-Fi, Bluetooth, sound, notifications) |

## Terminal and files

| Package | Origin | Command | Description |
|---|---|---|---|
| **btop** | 43PR | `btop` | system monitor: processes, CPU, memory |
| **cava** | 43PR | `cava` | audio visualizer |
| **cmatrix** | 43PR | `cmatrix` | Matrix-style falling characters (for fun) |
| **cowsay** | personal addition | `cowsay` | a cow says your text (also cowthink) |
| **eza** | 43PR | `eza` | better « ls », with icons and colors |
| **fastfetch** | 43PR | `fastfetch` | system summary with logo |
| **kitty** | 43PR | `kitty` | terminal (Super+T) |
| **man-db** | personal addition (journal) | `man` | command manual pages |
| **momoisay** | personal addition · local PKGBUILD | `momoisay` | like cowsay, with Momoi (Blue Archive); -a animation, -f freestyle; press a key to quit |
| **nano** | personal addition (journal) | `nano` | simple terminal text editor |
| **ncdu** | 43PR | `ncdu` | what takes up space on the disk? |
| **unzip** | 43PR | `unzip` | extracts .zip files |
| **yazi** | personal addition | `yazi` | terminal file manager, with image and PDF previews |

## Network and Bluetooth

| Package | Origin | Command | Description |
|---|---|---|---|
| **bluetui** | personal addition | `bluetui` | terminal Bluetooth manager |
| **wlctl-bin** | personal addition · AUR | `wlctl` | terminal Wi-Fi manager (careful: d deletes a saved network) |

## Sound and media

| Package | Origin | Command | Description |
|---|---|---|---|
| **mpv** | 43PR | `mpv` | video and audio player |
| **wiremix** | personal addition | `wiremix` | terminal audio mixer |

## Development

| Package | Origin | Command | Description |
|---|---|---|---|
| **git** | personal addition (journal) | `git` | version control (~/dotfiles repository) |
| **github-cli** | personal addition | `gh` | GitHub on the command line (token in the keyring) |
| **visual-studio-code-bin** | personal addition · AUR | `code` | VS Code, Microsoft build (compatible extensions) |
| **yay-bin** | personal addition (journal) · AUR | `yay` | installs and updates AUR packages |

## Internet and communication

| Package | Origin | Command | Description |
|---|---|---|---|
| **discord** | personal addition | `discord` | chat and calls |
| **firefox** | personal addition | `firefox` | web browser (Super+B) |

## System

| Package | Origin | Command | Description |
|---|---|---|---|
| **intel-gpu-tools** | personal addition (journal) | `intel_gpu_top` | Intel GPU usage |
| **snapper** | personal addition | `snapper` | system snapshots (roll back) |
| **sudo** | personal addition (journal) | `sudo` | run a command as administrator |

## Background packages and dependencies

<details>
<summary><b>80 packages used by the system or by other software, without being launched by hand (services, drivers, fonts, themes, libraries…)</b></summary>

| Package | Category | Origin | Description |
|---|---|---|---|
| **adw-gtk-theme** | Hyprland desktop | 43PR | GTK 3 app theme matching GNOME / libadwaita |
| **awww** | Hyprland desktop | 43PR | draws the wallpaper (with transitions) |
| **cliphist** | Hyprland desktop | 43PR | clipboard history (Super+V) |
| **gammastep** | Hyprland desktop | 43PR | blue light filter in the evening (night mode) |
| **gnome-themes-extra** | Hyprland desktop | 43PR | extra GTK themes (high contrast) |
| **grim** | Hyprland desktop | 43PR | takes screenshots (Print Screen key) |
| **hypridle** | Hyprland desktop | personal addition | auto sleep: locks at 15 min, screen off at 30 min, suspends at 1 h |
| **hyprpolkitagent** | Hyprland desktop | 43PR | password dialog when an app asks for administrator rights |
| **libayatana-appindicator** | Hyprland desktop | personal addition | application icons in the bar (udiskie's drive icon) |
| **libnotify** | Hyprland desktop | 43PR | sends notifications from scripts |
| **matugen** | Hyprland desktop | 43PR | generates the theme colors from the wallpaper |
| **otf-font-awesome** | Hyprland desktop | 43PR | icon font (bar) |
| **papirus-folders** | Hyprland desktop | 43PR · AUR | changes the color of Papirus folders |
| **papirus-icon-theme** | Hyprland desktop | 43PR | Papirus icon set |
| **slurp** | Hyprland desktop | 43PR | selects an area with the mouse (screenshots) |
| **ttf-iosevka-nerd** | Hyprland desktop | 43PR | Iosevka monospace font with icons |
| **ttf-jetbrains-mono-nerd** | Hyprland desktop | 43PR | terminal font (JetBrains Mono + icons) |
| **ttf-roboto-mono** | Hyprland desktop | 43PR | Roboto Mono monospace font |
| **ttf-tabler-icons** | Hyprland desktop | 43PR · AUR | icon font (bar, Quickshell) |
| **wl-clipboard** | Hyprland desktop | 43PR | copy / paste from the command line |
| **xdg-desktop-portal-gtk** | Hyprland desktop | 43PR | « Open / Save » dialogs for apps |
| **xdg-desktop-portal-hyprland** | Hyprland desktop | 43PR | screen sharing and screenshots for apps (video calls…) |
| **xdg-user-dirs** | Hyprland desktop | 43PR | creates the Documents, Pictures, Downloads… folders |
| **xdg-utils** | Hyprland desktop | 43PR | opens files and links with the right app |
| **xorg-xwayland** | Hyprland desktop | 43PR | runs older X11 apps under Wayland |
| **zenity** | Hyprland desktop | 43PR | graphical dialogs for scripts |
| **7zip** | Terminal and files | personal addition | 7z, zip, rar… archives (yazi previews) |
| **fd** | Terminal and files | personal addition | fast file search by name (used by yazi) |
| **ffmpegthumbnailer** | Terminal and files | 43PR | video thumbnails (previews) |
| **fzf** | Terminal and files | personal addition | interactive fuzzy search (raccourcis, outils, yazi) |
| **gvfs** | Terminal and files | 43PR | trash, disks and network shares for GTK apps (Open / Save dialogs) |
| **jq** | Terminal and files | personal addition | reads JSON in scripts (waybar notification counter) |
| **poppler** | Terminal and files | personal addition | reads PDFs (yazi previews) |
| **ripgrep** | Terminal and files | personal addition | text search inside files (used by yazi) |
| **starship** | Terminal and files | 43PR | shell prompt (folder, git branch…) |
| **udiskie** | Terminal and files | personal addition | mounts USB sticks and disks automatically (started with Hyprland) |
| **zoxide** | Terminal and files | personal addition | remembers frequent folders (yazi's Z key; « z » not enabled in zsh) |
| **zsh** | Terminal and files | 43PR | command shell |
| **zsh-autocomplete** | Terminal and files | 43PR | live completion while typing |
| **zsh-autosuggestions** | Terminal and files | 43PR | greyed suggestions from history (→ to accept) |
| **zsh-syntax-highlighting** | Terminal and files | 43PR | colors for typed commands (red = unknown command) |
| **bluez** | Network and Bluetooth | 43PR | Bluetooth service |
| **bluez-utils** | Network and Bluetooth | 43PR | Bluetooth on the command line |
| **networkmanager** | Network and Bluetooth | 43PR | Wi-Fi and connection management |
| **ffmpeg** | Sound and media | 43PR | audio / video conversion and recording |
| **imagemagick** | Sound and media | 43PR | command-line image conversion and editing |
| **pipewire** | Sound and media | 43PR | audio and video server |
| **pipewire-audio** | Sound and media | 43PR | PipeWire audio support |
| **pipewire-pulse** | Sound and media | 43PR | compatibility with PulseAudio apps |
| **playerctl** | Sound and media | 43PR | play / pause / next track (media keys) |
| **sof-firmware** | Sound and media | personal addition (journal) | firmware for the laptop's sound chip |
| **wireplumber** | Sound and media | 43PR | picks audio outputs / inputs |
| **base-devel** | Development | personal addition (journal) | build tools (needed for the AUR) |
| **python-gobject** | Development | 43PR | Python for GTK (theme scripts, default browser) |
| **base** | System | personal addition (journal) | minimal Arch Linux base |
| **brightnessctl** | System | 43PR | screen brightness and keyboard backlight |
| **btrfs-progs** | System | personal addition (journal) | btrfs file system tools |
| **dmidecode** | System | 43PR | hardware information |
| **gnome-keyring** | System | personal addition | encrypted password keyring (GitHub token) |
| **greetd** | System | personal addition | login screen service at boot (tty1) |
| **greetd-tuigreet** | System | personal addition | text login screen: username, password, then Hyprland |
| **intel-media-driver** | System | personal addition (journal) | hardware video decoding (videos use less battery) |
| **intel-ucode** | System | personal addition (journal) | Intel CPU fixes, loaded at boot |
| **linux** | System | personal addition (journal) | Linux kernel |
| **linux-firmware** | System | personal addition (journal) | hardware firmware (Wi-Fi, etc.) |
| **lm\_sensors** | System | 43PR | CPU temperatures (bar) |
| **mesa** | System | personal addition (journal) | OpenGL graphics driver |
| **power-profiles-daemon** | System | 43PR | power profiles (power saver, balanced, performance) |
| **snap-pac** | System | personal addition | automatic snapshot before / after each pacman |
| **socat** | System | 43PR | communication between scripts and Hyprland |
| **upower** | System | 43PR | battery status (bar) |
| **vulkan-intel** | System | personal addition (journal) | Vulkan graphics driver (Intel) |
| **zram-generator** | System | personal addition | compressed swap in RAM (zram) |
| **dconf** | Libraries and dependencies (less useful day to day) | 43PR | settings database for GTK apps |
| **gsettings-desktop-schemas** | Libraries and dependencies (less useful day to day) | 43PR | common settings for GTK apps |
| **gtk3** | Libraries and dependencies (less useful day to day) | 43PR | GTK 3 graphics library |
| **gtk4** | Libraries and dependencies (less useful day to day) | 43PR | GTK 4 graphics library |
| **qt6-5compat** | Libraries and dependencies (less useful day to day) | 43PR | Qt 5 compatibility (Quickshell) |
| **qt6-imageformats** | Libraries and dependencies (less useful day to day) | personal addition | extra image formats for Qt: WebP, TIFF… (wallpaper picker thumbnails) |
| **qt6-wayland** | Libraries and dependencies (less useful day to day) | 43PR | Qt on Wayland (Quickshell) |

</details>
