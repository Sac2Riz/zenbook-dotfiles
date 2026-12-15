# Installed software

🇬🇧 [English](packages.md) · 🇫🇷 [Français](logiciels.md)

> Generated automatically by `aide/generer-docs.sh` (git pre-commit hook): do not edit by hand.

The 105 packages installed explicitly (`pacman -Qqe`) on the ZenBook, what they do, how to launch them and where they come from. Same content as **Super+F2** (`outils` command).

**Origin**: *43PR* = from the 43PR/dotfiles base; *personal addition* = added in `packages.txt` (« Ajouts personnels » section); *journal* = documented in [changes.md](changes.md); *AUR* = Arch User Repository (installed with yay).

## Hyprland desktop

| Package | Origin | Command | Description |
|---|---|---|---|
| **adw-gtk-theme** | 43PR |  | GTK 3 app theme matching GNOME / libadwaita |
| **awww** | 43PR | `awww` | draws the wallpaper (with transitions) |
| **cliphist** | 43PR | `cliphist` | clipboard history (Super+V) |
| **gammastep** | 43PR | `gammastep` | blue light filter in the evening (night mode) |
| **gnome-themes-extra** | 43PR |  | extra GTK themes (high contrast) |
| **grim** | 43PR | `grim` | takes screenshots (Delete key) |
| **hypridle** | personal addition |  | auto sleep: locks at 15 min, screen off at 30 min, suspends at 1 h |
| **hyprland** | 43PR | `Hyprland` | Wayland window manager: the desktop itself |
| **hyprpolkitagent** | 43PR |  | password dialog when an app asks for administrator rights |
| **libnotify** | 43PR | `notify-send` | sends notifications from scripts |
| **matugen** | 43PR | `matugen` | generates the theme colors from the wallpaper |
| **otf-font-awesome** | 43PR |  | icon font (bar) |
| **papirus-folders** | 43PR · AUR | `papirus-folders` | changes the color of Papirus folders |
| **papirus-icon-theme** | 43PR |  | Papirus icon set |
| **quickshell** | 43PR | `qs` | launcher, notifications, lock screen, settings (Super+I); its bar is hidden |
| **slurp** | 43PR | `slurp` | selects an area with the mouse (screenshots) |
| **ttf-iosevka-nerd** | 43PR |  | Iosevka monospace font with icons |
| **ttf-jetbrains-mono-nerd** | 43PR |  | terminal font (JetBrains Mono + icons) |
| **ttf-roboto-mono** | 43PR |  | Roboto Mono monospace font |
| **ttf-tabler-icons** | 43PR · AUR |  | icon font (bar, Quickshell) |
| **waybar** | personal addition | `waybar` | top bar (clicks: Wi-Fi, Bluetooth, sound, notifications) |
| **wl-clipboard** | 43PR | `wl-copy`, `wl-paste` | copy / paste from the command line |
| **xdg-desktop-portal-gtk** | 43PR |  | « Open / Save » dialogs for apps |
| **xdg-desktop-portal-hyprland** | 43PR |  | screen sharing and screenshots for apps (video calls…) |
| **xdg-user-dirs** | 43PR | `xdg-user-dirs-update` | creates the Documents, Pictures, Downloads… folders |
| **xdg-utils** | 43PR | `xdg-open` | opens files and links with the right app |
| **xorg-xwayland** | 43PR |  | runs older X11 apps under Wayland |
| **zenity** | 43PR | `zenity` | graphical dialogs for scripts |

## Terminal and files

| Package | Origin | Command | Description |
|---|---|---|---|
| **7zip** | personal addition | `7z` | 7z, zip, rar… archives (yazi previews) |
| **btop** | 43PR | `btop` | system monitor: processes, CPU, memory |
| **cava** | 43PR | `cava` | audio visualizer |
| **cmatrix** | 43PR | `cmatrix` | Matrix-style falling characters (for fun) |
| **eza** | 43PR | `eza` | better « ls », with icons and colors |
| **fastfetch** | 43PR | `fastfetch` | system summary with logo |
| **fd** | personal addition | `fd` | fast file search by name (used by yazi) |
| **ffmpegthumbnailer** | 43PR |  | video thumbnails (previews) |
| **fzf** | personal addition | `fzf` | interactive fuzzy search (raccourcis, outils, yazi) |
| **gvfs** | 43PR |  | trash, disks and network shares for GTK apps (Open / Save dialogs) |
| **jq** | personal addition | `jq` | reads JSON in scripts (waybar notification counter) |
| **kitty** | 43PR | `kitty` | terminal (Super+T) |
| **man-db** | personal addition (journal) | `man` | command manual pages |
| **nano** | personal addition (journal) | `nano` | simple terminal text editor |
| **ncdu** | 43PR | `ncdu` | what takes up space on the disk? |
| **poppler** | personal addition | `pdftotext` | reads PDFs (yazi previews) |
| **ripgrep** | personal addition | `rg` | text search inside files (used by yazi) |
| **starship** | 43PR | `starship` | shell prompt (folder, git branch…) |
| **udiskie** | personal addition | `udiskie` | mounts USB sticks and disks automatically (started with Hyprland) |
| **unzip** | 43PR | `unzip` | extracts .zip files |
| **yazi** | personal addition | `yazi` | terminal file manager, with image and PDF previews |
| **zoxide** | personal addition | `zoxide` | remembers frequent folders (yazi's Z key; « z » not enabled in zsh) |
| **zsh** | 43PR | `zsh` | command shell |
| **zsh-autocomplete** | 43PR |  | live completion while typing |
| **zsh-autosuggestions** | 43PR |  | greyed suggestions from history (→ to accept) |
| **zsh-syntax-highlighting** | 43PR |  | colors for typed commands (red = unknown command) |

## Network and Bluetooth

| Package | Origin | Command | Description |
|---|---|---|---|
| **bluetui** | personal addition | `bluetui` | terminal Bluetooth manager |
| **bluez** | 43PR |  | Bluetooth service |
| **bluez-utils** | 43PR | `bluetoothctl` | Bluetooth on the command line |
| **networkmanager** | 43PR | `nmcli` | Wi-Fi and connection management |
| **wlctl-bin** | personal addition · AUR | `wlctl` | terminal Wi-Fi manager (careful: d deletes a saved network) |

## Sound and media

| Package | Origin | Command | Description |
|---|---|---|---|
| **ffmpeg** | 43PR | `ffmpeg` | audio / video conversion and recording |
| **imagemagick** | 43PR | `magick` | command-line image conversion and editing |
| **mpv** | 43PR | `mpv` | video and audio player |
| **pipewire** | 43PR |  | audio and video server |
| **pipewire-audio** | 43PR |  | PipeWire audio support |
| **pipewire-pulse** | 43PR |  | compatibility with PulseAudio apps |
| **playerctl** | 43PR | `playerctl` | play / pause / next track (media keys) |
| **sof-firmware** | personal addition (journal) |  | firmware for the laptop's sound chip |
| **wiremix** | personal addition | `wiremix` | terminal audio mixer |
| **wireplumber** | 43PR | `wpctl` | picks audio outputs / inputs |

## Development

| Package | Origin | Command | Description |
|---|---|---|---|
| **base-devel** | personal addition (journal) |  | build tools (needed for the AUR) |
| **git** | personal addition (journal) | `git` | version control (~/dotfiles repository) |
| **github-cli** | personal addition | `gh` | GitHub on the command line (token in the keyring) |
| **python-gobject** | 43PR |  | Python for GTK (theme scripts, default browser) |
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
| **base** | personal addition (journal) |  | minimal Arch Linux base |
| **brightnessctl** | 43PR | `brightnessctl` | screen brightness and keyboard backlight |
| **btrfs-progs** | personal addition (journal) | `btrfs` | btrfs file system tools |
| **dmidecode** | 43PR | `dmidecode` | hardware information |
| **gnome-keyring** | personal addition |  | encrypted password keyring (GitHub token) |
| **greetd** | personal addition |  | login screen service at boot (tty1) |
| **greetd-tuigreet** | personal addition | `tuigreet` | text login screen: username, password, then Hyprland |
| **intel-gpu-tools** | personal addition (journal) | `intel_gpu_top` | Intel GPU usage |
| **intel-media-driver** | personal addition (journal) |  | hardware video decoding (videos use less battery) |
| **intel-ucode** | personal addition (journal) |  | Intel CPU fixes, loaded at boot |
| **linux** | personal addition (journal) |  | Linux kernel |
| **linux-firmware** | personal addition (journal) |  | hardware firmware (Wi-Fi, etc.) |
| **lm\_sensors** | 43PR | `sensors` | CPU temperatures (bar) |
| **mesa** | personal addition (journal) |  | OpenGL graphics driver |
| **power-profiles-daemon** | 43PR | `powerprofilesctl` | power profiles (power saver, balanced, performance) |
| **snap-pac** | personal addition |  | automatic snapshot before / after each pacman |
| **snapper** | personal addition | `snapper` | system snapshots (roll back) |
| **socat** | 43PR | `socat` | communication between scripts and Hyprland |
| **sudo** | personal addition (journal) | `sudo` | run a command as administrator |
| **upower** | 43PR | `upower` | battery status (bar) |
| **vulkan-intel** | personal addition (journal) |  | Vulkan graphics driver (Intel) |
| **zram-generator** | personal addition |  | compressed swap in RAM (zram) |

## Libraries and dependencies (less useful day to day)

| Package | Origin | Command | Description |
|---|---|---|---|
| **dconf** | 43PR |  | settings database for GTK apps |
| **gsettings-desktop-schemas** | 43PR |  | common settings for GTK apps |
| **gtk3** | 43PR |  | GTK 3 graphics library |
| **gtk4** | 43PR |  | GTK 4 graphics library |
| **qt6-5compat** | 43PR |  | Qt 5 compatibility (Quickshell) |
| **qt6-wayland** | 43PR |  | Qt on Wayland (Quickshell) |
