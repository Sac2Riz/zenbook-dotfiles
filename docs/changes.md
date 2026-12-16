# Change log

🇬🇧 English · 🇫🇷 [Français](modifications.md)

Machine: ASUS ZenBook Flip 13 UX362FA (i7-8565U, Intel UHD 620, 8 GB RAM, 1920x1080)
System: Arch Linux, btrfs + snapper, Hyprland + Quickshell + waybar
Repository: https://github.com/Sac2Riz/zenbook-dotfiles (based on https://github.com/43PR/dotfiles)

Goal: be able to reinstall the machine from this repository, keeping what is still in use.
Each entry gives its status: **active**, or **dropped (date)**. Modified system files are
copied into `system/` with their real path (`system/etc/fstab` → `/etc/fstab`). Files of
`$HOME` outside `~/.config` are in `home/`.

This is the English translation of [modifications.md](modifications.md) (the French journal
is the reference; both are updated together). Dates are day/month/year.

---

## Base install (14/12/2026)

### Base system packages (Arch base install, before this repository)
- **What**: packages installed during the Arch install (pacstrap), before `install.sh`;
  listed in the README (step 1) because `install.sh` does not install them.
- **Packages**: `base` `linux` `linux-firmware` `intel-ucode` `btrfs-progs` `sudo` `nano`
  `man-db` `networkmanager` `git` `mesa` `vulkan-intel` `intel-media-driver` `sof-firmware`
  `intel-gpu-tools`
- **Status**: active.

### fstab: `subvolid=` removed and `/boot` in 0077
- **What**: in `/etc/fstab`, the `subvolid=` options are removed (only `subvol=` remains);
  `/boot` (vfat) is mounted with `fmask=0077,dmask=0077`.
- **Why**: with `subvolid=`, restoring a snapshot (which replaces `@` with another
  subvolume, hence another ID) no longer boots. `fmask/dmask=0077` keeps `/boot` (including
  systemd-boot's random seed) from being readable by everyone.
- **Repository files**: `system/etc/fstab` (reference: the UUIDs belong to this disk, do not
  copy it as is to another disk).
- **Outside the repository**: `/etc/fstab`.
- **Packages**: none.
- **Status**: active.

### zram (compressed swap in RAM)
- **What**: `/etc/systemd/zram-generator.conf`: `zram-size = ram / 2`, `zstd`.
- **Why**: 8 GB of RAM, no swap partition; zram avoids memory stalls without wearing the SSD.
- **Repository files**: `system/etc/systemd/zram-generator.conf`.
- **Outside the repository**: `/etc/systemd/zram-generator.conf` (the
  `systemd-zram-setup@zram0` service is created automatically at boot).
- **Packages**: `zram-generator`.
- **Status**: active.

### snapper + snap-pac
- **What**: snapper `root` configuration for `/`, `@snapshots` subvolume mounted on
  `/.snapshots`, `snapper-timeline.timer` and `snapper-cleanup.timer` enabled, snap-pac takes
  a snapshot before/after each pacman transaction.
- **Why**: be able to roll back after an update or a configuration mistake.
- **Repository files**: `system/etc/snapper/configs/root` (default config from
  `snapper create-config`, hourly timeline, automatic cleanup).
- **Outside the repository**: `/etc/snapper/configs/root`, `/etc/conf.d/snapper`, the
  `/.snapshots` line of `/etc/fstab`, the systemd timers above.
- **Packages**: `snapper`, `snap-pac`.
- **Status**: active.

### yay-bin installed by hand
- **What**: `yay-bin` built with `makepkg -si` before running `./install.sh`.
- **Why**: `install.sh`'s automatic yay install had failed, and the script then skips every
  AUR package.
- **Repository files**: none.
- **Packages**: `yay-bin` (AUR), build dependencies `base-devel git`.
- **Status**: active.

### install.sh's Flathub warning ignored
- **What**: `install.sh` showed a warning about the Flathub remote, ignored.
- **Finding on 14/12/2026**: the `flathub` remote was actually configured (system level,
  `flatpak remotes`), no Flatpak application installed. Nothing to redo.
- **Status**: not applicable; flatpak dropped (15/12/2026), see « Package cleanup ».

### French keyboard in Hyprland
- **What**: `kb_layout = "fr"` in the `input` block of `hyprland.lua`.
- **Why**: AZERTY keyboard (the upstream repository uses `us`).
- **Repository files**: `.config/hypr/hyprland.lua`.
- **Status**: active.

### `~/.local/share/zsh` folder
- **What**: `~/.local/share/zsh` created.
- **Why**: `.zshrc` stores the folder history there; without it, a
  `chpwd_recent_filehandler` error on every `cd`.
- **Outside the repository**: `~/.local/share/zsh/`.
- **Status**: active.

### `~/.zprofile`: Hyprland at boot on TTY1
- **What**: `~/.zprofile` runs `exec start-hyprland` when on TTY1 outside Wayland (no login
  manager).
- **Repository files**: `home/.zprofile`; `~/.zprofile` is a symbolic link to it
  (`install.sh` only handles `.config/` and `.zshrc`, hence the manual link).
- **Status**: replaced by greetd (15/12/2026); kept as a fallback if greetd is disabled
  (console login on tty1).

### Firefox
- **What**: Firefox installed.
- **Why**: needed to log in to Claude Code (the repository's default browser, Brave, is not
  installed).
- **Packages**: `firefox`.
- **Status**: active.

---

## Customizations

### AZERTY-compatible keybindings (14/12/2026)
- **What**: the workspace keybindings (Super+1…0, Super+Shift+1…0) use the key codes
  `code:10` to `code:19`; the power menu moves from `GRAVE` to `twosuperior` (² key) and the
  light/dark theme from `period` to `colon` (: key). Quickshell's Settings > Keybinds page
  shows these defaults and can record the ² and : keys.
- **Why**: Hyprland compares the symbol the key produces *without* modifiers. On AZERTY, the
  top row gives & é " ' ( … and not 1 2 3, the ` key does not exist, and the period needs
  Shift: these keybindings never fired.
- **Repository files**: `.config/hypr/keybinds.lua`,
  `.config/quickshell/modules/settings/pages/KeybindsPage.qml`.
- **Status**: active.

### Caps Lock gives digits (14/12/2026)
- **What**: `kb_options = "caps:digits_row"` in the `input` block of `hyprland.lua`.
- **Why**: Windows behavior: with Caps Lock, the top row gives 1 2 3… without holding Shift,
  on top of capitals. Other keys (ù , ; : ! etc.) do not change. Preferred over
  `caps:shiftlock`, which locks Shift on *all* keys (ù → %, ! → §, ; → .…).
- **Repository files**: `.config/hypr/hyprland.lua`.
- **Status**: active.

### Keyboard backlight: diagnosis, no change (14/12/2026)
- **Symptom**: keyboard backlight off, seemed not to work.
- **Diagnosis**:
  - `brightnessctl --list`: device `asus::kbd_backlight` present (levels 0 to 3), driven by
    `asus-nb-wmi`; it was at 0.
  - `brightnessctl -d asus::kbd_backlight set 2` works without root (access through
    systemd-logind): no group or udev rule needed.
  - wev test + level readings: **Fn+F7** cycles 0 → 1 → 2 → 3 → 0. The key is handled by the
    kernel (`asus-nb-wmi`) and sends no `XF86KbdBrightnessUp/Down` to Hyprland: a keybinding
    in keybinds.lua would be useless.
  - Fn+F2/F3 (volume) and Fn+F4/F5 (screen brightness) work through the existing
    keybindings of keybinds.lua.
- **Cause**: the level was 0 and `systemd-backlight@leds:asus::kbd_backlight` restores the
  level of the previous shutdown at boot; pressing Fn+F7 is enough.
- **Repository files / packages / outside the repository**: none (`wev` installed for the
  diagnosis, not added to packages.txt; uninstalled on 15/12/2026).
- **Status**: not applicable (works out of the box).

### hypridle: lock, screen off, suspend (14/12/2026)
- **What**: hypridle locks the screen after 15 min of inactivity, turns the screen off after
  30 min (back on with activity) and suspends after 1 h. The screen is also locked before
  every suspend (`before_sleep_cmd`), and `inhibit_sleep = 3` makes the suspend wait until
  the lock is effective.
- **Lock**: Quickshell lock screen (`qs ipc call lock lock`, the same as Super+Tab,
  ext-session-lock protocol), not hyprlock, which upstream removed.
- **Startup**: systemd user service shipped with the package (`hypridle.service`, bound to
  `graphical-session.target`): starts and stops with the Hyprland session, restarted on
  error. Added to `USER_SERVICES` in `install.sh`.
- **Notes**: with the Lua config, `hyprctl dispatch` expects Lua:
  `hyprctl dispatch 'hl.dsp.dpms({action = "off"})'` (the old `dpms off` syntax fails). Any
  touch on the touchpad counts as activity and resets the timers.
- **Test**: 20/40/60 s timeouts (temporary copy of the config): lock, screen off, suspend
  and wake-up validated on 14/12/2026.
- **Repository files**: `.config/hypr/hypridle.conf`, `install.sh`, `packages.txt`.
- **Outside the repository**: link
  `~/.config/systemd/user/graphical-session.target.wants/hypridle.service` (created by
  `systemctl --user enable`).
- **Packages**: `hypridle`.
- **Status**: active.

### Incident: home Wi-Fi profile deleted during a test (14/12/2026)
- **What**: the NetworkManager profile of the home Wi-Fi (`home box SSID`) was deleted at
  19:02:22; only `lo` remained in `nmcli connection show`. Profile recreated by hand by
  the owner (the password is written nowhere in this repository).
- **Cause**: Claude Code launched `wlctl` automatically in a pseudo-terminal
  (`script -qec "timeout 3 wlctl"`) to check that it started. `journalctl -u NetworkManager`:
  `audit: op="connection-delete" name="<home box SSID>" pid=148391 uid=1000
  result="success"`, 0.15 s after wlctl started, whose output showed « … is removed ». The
  exact trigger is unknown (probably bytes received on the terminal input and read as the
  « forget this network » key); it was not reproduced on purpose.
- **Rule adopted**: never launch an interactive network tool (wlctl, nmtui, bluetui…) in an
  automated test; only check `--version` / `--help`. Added to CLAUDE.md.
- **Files / packages / outside the repository**: no network configuration change.
- **Status**: solved (profile recreated, connection restored).

### Applications: yazi, bluetui, wlctl, wiremix, VS Code, Discord (14/12/2026)
- **What**:
  - `yazi` + `poppler fd ripgrep fzf zoxide 7zip` (previews and search);
  - `bluetui` (Bluetooth), `wlctl-bin` (Wi-Fi through NetworkManager, a fork of impala;
    neither impala nor iwd installed, network configuration unchanged), `wiremix`
    (PipeWire audio);
  - `visual-studio-code-bin` (Microsoft build, for extension compatibility);
  - `discord`.
- **Wayland**: VS Code and Discord run natively on Wayland (`xwayland = False` in
  `hyprctl clients`). For VS Code, `~/.config/code-flags.conf` (read by `/usr/bin/code`)
  makes the choice explicit: `--ozone-platform-hint=auto` and `--enable-wayland-ime`.
- **Launcher**: yazi, wiremix, VS Code and Discord have their own `.desktop` entry. Entries
  added for bluetui and wlctl (`Terminal=true`: the Quickshell launcher opens them in kitty).
- **Checks**: `--version` for the terminal tools; yazi run for 3 s without error. See the
  Wi-Fi incident above: network tools are no longer launched in automated tests.
- **Repository files**: `.config/code-flags.conf` (linked by install.sh),
  `home/.local/share/applications/bluetui.desktop`,
  `home/.local/share/applications/wlctl.desktop`, `packages.txt`.
- **Outside the repository**: links `~/.local/share/applications/{bluetui,wlctl}.desktop` to
  the repository.
- **Packages**: `yazi poppler fd ripgrep fzf zoxide 7zip bluetui wiremix discord`
  (official), `wlctl-bin visual-studio-code-bin` (AUR).
- **Status**: active.

### kitty on native Wayland (14/12/2026)
- **What**: `linux_display_server auto` (instead of `x11`) in `kitty.conf`.
- **Why**: kitty ran under XWayland (`hyprctl clients`: `xwayland = True`). Cause: upstream
  (commit a3d1a92) forces `x11` to work around an EGL failure on old Intel Ivy Bridge GPUs
  (HD 4000). The UHD 620 handles EGL: Wayland test without errors, new windows
  `xwayland = False`. No environment variable in `hyprland.lua` forced X11.
- **To watch**: an upstream update (`update.sh`) may bring back `x11`.
- **Repository files**: `.config/kitty/kitty.conf`.
- **Status**: active.

### Firefox as the browser, Brave removed from the config (14/12/2026)
- **What**: `browser = "firefox"` in `hyprland.lua`; Brave window rule (commented out)
  adapted to Firefox in `rules.lua`; Firefox set as the XDG default browser
  (`xdg-settings` + `xdg-mime` for http, https, text/html, xhtml).
- **Why**: upstream uses Brave, not installed and not wanted. Super+B (`default-browser.py`)
  and `$BROWSER` (terminal, VS Code) read the XDG default browser: it is now set explicitly,
  instead of relying on Firefox being the only installed browser.
- **Not changed**: Quickshell's lists of supported browsers (`KeybindsPage.qml`: choice in
  Settings, shown only if installed; `Bar.qml`, `MediaOsd.qml`: media player detection).
  Firefox is already in them.
- **Repository files**: `.config/hypr/hyprland.lua`, `.config/hypr/rules.lua`.
- **Outside the repository**: `~/.config/mimeapps.list` (rewritten by applications, so not
  linked to the repository: redone by `post-install.sh`).
- **Status**: active.

### Script permissions, xed reordering (14/12/2026)
- **What**: executable bit (755) committed for `update-dot-cursor.py`, `spotify-queue.py`,
  `spotify_cdp.py`; change to `xed/accels` reverted.
- **Why**: `install.sh` (and `update.sh`) runs `chmod +x` on every `.sh`/`.py` of `.config`,
  which left these three files « modified » in git. Once the permissions are committed, the
  difference does not come back. `core.fileMode` is left at `true` to keep seeing real
  permission changes. `xed/accels`: a commented line simply moved by xed, no effect.
- **Repository files**: the three scripts above (permissions only).
- **Status**: active.

### github-cli and publishing the repository (14/12/2026)
- **What**: `github-cli` installed, login with `gh auth login` (GitHub.com, HTTPS, git
  credentials handled by gh, browser login), then `git push origin main` to the public fork
  `Sac2Riz/43PR`.
- **Before publishing**: the Wi-Fi network name (quoted in the incident entry) was replaced
  by « home box SSID » and the unpushed local commits were rewritten (`git filter-branch`),
  so that it does not appear in the public history. Rule added to CLAUDE.md.
- **Outside the repository**: `~/.config/gh/` (access token: never add it to the repository).
- **Packages**: `github-cli`.
- **Status**: active.

### GitHub token in the encrypted keyring (gnome-keyring) (14/12/2026)
- **What**:
  - `.config/gh/` added to `.gitignore` (checked with `git check-ignore`);
  - gnome-keyring installed, started by the systemd user socket `gnome-keyring-daemon.socket`
    (enabled by the package, added to `USER_SERVICES` in `install.sh`);
  - `/etc/pam.d/login`: `pam_gnome_keyring.so` (`optional` lines) to create and unlock the
    « login » keyring with the session password on TTY1;
  - `gh auth logout` then `gh auth login` to store the token in the keyring.
- **Why**: `gh auth login` had written the token in plain text in `~/.config/gh/hosts.yml`
  (mode 600, never tracked by git: no `gho_` in the history). With a Secret Service
  available, gh stores it encrypted.
- **Repository files**: `.gitignore`, `install.sh`, `packages.txt`, `system/etc/pam.d/login`.
- **Outside the repository**: `/etc/pam.d/login` (backup of the original:
  `/etc/pam.d/login.avant-keyring`), keyring `~/.local/share/keyrings/`.
- **Packages**: `gnome-keyring`, `libsecret`.
- **Check**: after reboot, `gkr-pam: unlocked login keyring` in the journal; `gh auth status`
  shows `(keyring)` and `hosts.yml` no longer contains `oauth_token`.
- **Status**: active.

### Cheat sheet (14/12/2026)
- **What**: `AIDE-MEMOIRE.md` at the root of the repository: Hyprland keybindings (read with
  `hyprctl binds`), Fn keys, hypridle, terminal tools, packages, snapper, git, gh.
- **Why**: quickly find the keybindings and commands of this install.
- **Repository files**: `AIDE-MEMOIRE.md`.
- **Status**: replaced (15/12/2026) by raccourcis.md / keybinds.md, generated automatically;
  `AIDE-MEMOIRE.md` deleted.

### `raccourcis` and `outils` commands (Super+F1 / Super+F2) (14/12/2026)
- **What**: two commands with live search (fzf, exact match), also opened by Super+F1 /
  Super+F2 in a floating, centered kitty window (1100×650).
  - `raccourcis` (keybindings): the Hyprland keybindings are read **automatically**:
    `aide/extraire-raccourcis.lua` runs the real config (hyprland.lua → keybinds.lua,
    Quickshell state) with a fake `hl` object that records each `bind`. Keys shown in AZERTY
    (code:10 → &, twosuperior → ², XF86… → Fn+F…). Description: `-- aide: …` comment on the
    bind's line (added for Super+Space and the magnifier), otherwise guessed from the action.
    The rest (ZenBook, kitty, yazi, Firefox, VS Code, wiremix, wlctl, bluetui, Discord,
    Claude Code, snapper / gh / git / nmcli commands) is in `aide/raccourcis.txt`, maintained
    by hand; every shortcut there was checked in the real config (kitty's keymap, Firefox's
    omni.ja) or the official documentation (VS Code PDF, Claude Code docs, yazi / wlctl /
    wiremix / bluetui READMEs). Discord: could not be checked (help site unreachable by the
    tools), section to complete by hand.
  - `outils` (software): list computed at each run (`pacman -Qqe`, AUR through
    `pacman -Qqm`), French descriptions in `aide/outils.txt` (otherwise pacman's description
    « to translate »), origin: 43PR part or « Ajouts personnels » section of packages.txt, or a
    « **Paquets** » line / pacman command of the journal; otherwise « ⚠ UNTRACKED ».
- **Finding on 14/12/2026**: 15 untracked packages: Arch base install (base, linux,
  linux-firmware, intel-ucode, mesa, vulkan-intel, intel-media-driver, sof-firmware, sudo,
  nano, man-db, btrfs-progs), intel-gpu-tools, wev, yay-bin-debug.
- **Details**: the colors follow the theme (16-color terminal palette, `fzf --color=16`). The
  window uses `remember_window_size=no`, otherwise kitty forces the size of its last window
  and ignores the `size` rule. Hyprland: class pattern as a regular expression
  (`^(aide-memoire)$`), not a Lua pattern.
- **Repository files**: `bin/raccourcis`, `bin/outils`, `aide/aide_commun.py`,
  `aide/extraire-raccourcis.lua`, `aide/raccourcis.txt`, `aide/outils.txt`,
  `.config/hypr/keybinds.lua`, `.config/hypr/rules.lua`, `AIDE-MEMOIRE.md`, `packages.txt`.
- **Outside the repository**: links `~/.local/bin/raccourcis` and `~/.local/bin/outils`
  (zsh's PATH already contains `~/.local/bin`, line 93 of .zshrc).
- **Packages**: `lua` (already present as a dependency, made explicit), `fzf` (already
  tracked).
- **Status**: active.

### Package cleanup: 16 packages uninstalled (15/12/2026)
- **What**: uninstall (`pacman -Rns`, 70 packages with dependencies, ~226 MiB) of the
  graphical applications replaced by terminal equivalents; snapper snapshot « Avant tri des
  paquets » taken just before.
- **Dropped (15/12/2026)**:
  - `mpvpaper` dropped (15/12/2026): video wallpapers. The wallpaper picker (unchanged) can
    still start one: picking a video no longer does anything. `live-wallpaper-pause.sh` is no
    longer started at login (the script stays).
  - `gpu-screen-recorder` dropped (15/12/2026): Super+R (screen recording) disabled, kept as
    a comment in keybinds.lua.
  - `tesseract`, `tesseract-data-eng` dropped (15/12/2026): Shift+F12 (OCR) disabled, kept as
    a comment.
  - `network-manager-applet` dropped (15/12/2026): `nm-applet` removed from startup; Wi-Fi
    through wlctl.
  - `blueman` dropped (15/12/2026): Bluetooth through bluetui.
  - `pavucontrol` dropped (15/12/2026): sound through wiremix.
  - `thunar`, `thunar-volman`, `thunar-archive-plugin`, `tumbler` dropped (15/12/2026):
    Super+E opens yazi in kitty (`fileManager = "kitty -e yazi"`); yazi becomes the default
    application for folders; `udiskie` replaces thunar-volman.
  - `xed` dropped (15/12/2026): text editing in VS Code or in the terminal.
  - `nwg-look` dropped (15/12/2026): GTK theme already handled by the 43PR theme script.
  - `nvtop` dropped (15/12/2026): no dedicated GPU (btop is enough).
  - `flatpak` dropped (15/12/2026): no Flatpak application; Quickshell's Updates and Storage
    pages check whether it exists and skip it.
  - `wev` dropped (15/12/2026): installed only for a diagnosis.
  - `hyprlock`: already absent (removed upstream), nothing to do.
- **Repository files**: `.config/hypr/hyprland.lua` (fileManager, startup: nm-applet and
  live-wallpaper-pause removed, udiskie added), `.config/hypr/keybinds.lua` (Super+R and
  Shift+F12 commented out), `.config/hypr/rules.lua` (pavucontrol, blueman,
  nm-connection-editor rules removed), `bin/raccourcis` (yazi launched through `kitty -e`
  recognized), `packages.txt`, `aide/outils.txt`, `AIDE-MEMOIRE.md`.
- **Outside the repository**: `~/.config/mimeapps.list`: `inode/directory=yazi.desktop`
  (`xdg-mime default yazi.desktop inode/directory`).
- **Packages**: `udiskie` (automatic mounting of USB sticks, started by Hyprland, no tray
  icon).
- **Left in place**: upstream `.config/xed` and `.config/nwg-look` configs (no effect,
  recreated by update.sh); Quickshell's OCR setting (no effect).
- **Status**: active.

### Floating windows: move / resize with the touchpad (15/12/2026)
- **Finding**: the keybindings existed and were active (Super+Space toggles floating,
  Super+left click moves, Super+right click resizes), but on a touchpad you must hold Super,
  press the pad and slide at the same time.
- **What**: two « mouse » keybindings on keyboard keys (a Hyprland feature meant for
  touchpads): hold Super+Ctrl + slide one finger = move, hold Super+Alt + slide one finger =
  resize.
- **Repository files**: `.config/hypr/keybinds.lua`, `bin/raccourcis` (key names),
  `AIDE-MEMOIRE.md`.
- **Packages / outside the repository**: none.
- **Status**: active (tested on the touchpad by the owner on 15/12/2026).

### Lock screen: blurred wallpaper instead of the windows (15/12/2026)
- **Finding**: Lock.qml already shows the blurred wallpaper by default (default settings:
  « Use wallpaper », 85 % blur), but it reads the current wallpaper from
  `~/.cache/43pr/last-wallpaper`, written only by the wallpaper picker. The wallpaper had
  been set by the installer (theme script, `~/.local/state/43pr/state.json`), so this file
  did not exist: fallback to a screenshot, hence the visible windows.
- **What**: `wallpaper-restore.sh` (run at each Hyprland start) writes this file from
  `state.json`. Lock.qml, the picker and their settings are not changed. Checked with the
  preview (`qs ipc call lock preview`): blurred wallpaper, no windows.
- **Repository files**: `.config/hypr/scripts/wallpaper-restore.sh`.
- **Outside the repository**: `~/.cache/43pr/last-wallpaper` (recreated automatically).
- **Packages**: none.
- **Status**: active.

### Bar: waybar replaces the Quickshell bar (15/12/2026)
- **What**: waybar bar based on https://github.com/cooxeo/waybar-config (commit db4209c,
  3 files: config, style, grey palette), at the top. Quickshell keeps running for everything
  else (lock, menus, wallpaper picker, settings, notifications, sounds); only its bar is
  hidden (`services/BarBus.qml`: `visible: false`).
- **Changes to the original config**:
  - Bluetooth / Wi-Fi / sound clicks: bluetui / wlctl / wiremix in a floating, centered
    900×600 kitty (`tui.sh`, class `waybar-<app>`, `waybar-tui` rule in rules.lua), a second
    click closes it; right-click on sound: mute (the original: blueman-manager,
    nm-connection-editor, mute on left click);
  - power button: Quickshell power menu (`qs ipc call powermenu toggle`); the original ran
    `hyprctl dispatch exit` (logs out without confirmation, and invalid with Hyprland 0.57's
    Lua config);
  - new notification icon (`notifications.sh`): count = size of the history
    `~/.cache/43pr/notifications.json`, same calculation as the Quickshell bar (Quickshell has
    no notion of « unread »); « do not disturb » state through
    `qs ipc call notifications isDnd`. Click: Quickshell panel; right-click: do not disturb.
    The panel itself is not changed;
  - clock in French (`locale` + `{:L…}` format), click on the clock (swaync) removed,
    calendar font fixed (« Awaita Mono » does not exist);
  - Wi-Fi icon by signal strength, battery warning colors (30 % / 20 %).
- **Colors**: template `.config/43pr/templates/waybar-colors.css` added to the theme script's
  targets (`targets.toml`, `[waybar]` target) → `~/.config/waybar/colors.css` (generated,
  ignored by git), waybar reloaded with SIGUSR2 at each wallpaper change. Matugen and the
  other targets unchanged.
- **Keybinding**: Super+Shift+W shows / hides waybar (`pkill -SIGUSR1 -x waybar`) instead of
  the Quickshell bar.
- **Pitfall**: the Font Awesome icons (special characters) get lost when the config is copied
  by hand: config regenerated by a script from the original file.
- **Repository files**: `.config/waybar/{config.jsonc,style.css,notifications.sh,tui.sh}`,
  `.config/43pr/templates/waybar-colors.css`, `.config/43pr/targets.toml`,
  `.config/quickshell/services/BarBus.qml`, `.config/hypr/hyprland.lua` (waybar startup),
  `.config/hypr/keybinds.lua`, `.config/hypr/rules.lua`, `.gitignore`, `packages.txt`,
  `aide/outils.txt`, `aide/raccourcis.txt`, `AIDE-MEMOIRE.md`.
- **Outside the repository**: links `~/.config/waybar/*` and
  `~/.config/43pr/templates/waybar-colors.css` (created by install.sh like the other
  `.config` files), `~/.config/waybar/colors.css` (generated by `theme.py apply`).
- **Packages**: `waybar` (+ 13 dependencies), `jq` (already present, made tracked).
- **Status**: active.

### Startup: greetd + tuigreet login screen (15/12/2026)
- **Finding**: `~/.zprofile` worked (Hyprland's direct parent was `login`); the « command
  prompt » at boot was the tty1 console login (`zenbook login:`), after which Hyprland
  started by itself.
- **Choice**: greetd + tuigreet (text login screen), rather than autologin then Quickshell
  lock. Same security as before: no session opened without a password; the keyring is
  unlocked by the login password.
- **What**: greetd on tty1 (replaces getty@tty1, `Conflicts=` in the service) runs
  `tuigreet --time --remember --asterisks --greeting '…' --cmd start-hyprland` as the
  `greeter` user; after the password, `start-hyprland`. greetd's PAM file completed with
  `pam_gnome_keyring.so` (auth + session auto_start), like `/etc/pam.d/login`.
- **Checked after reboot**: chain greetd → start-hyprland → Hyprland; waybar, Quickshell (bar
  hidden), udiskie, hypridle started; nm-applet absent; `login` keyring unlocked,
  `gh auth status`: (keyring). Harmless journal message: « gkr-pam: couldn't unlock the login
  keyring » for the `greeter` user (no process remains under that user).
- **Rescue**: Ctrl+Alt+F2 = console; `sudo systemctl disable greetd` then reboot to go back
  to the console login (`.zprofile` starts Hyprland again).
- **Repository files**: `system/etc/greetd/config.toml`, `system/etc/pam.d/greetd`,
  `packages.txt`, `aide/outils.txt`, `AIDE-MEMOIRE.md`.
- **Outside the repository**: `/etc/greetd/config.toml`, `/etc/pam.d/greetd` (copies in
  `system/`), `greetd.service` enabled.
- **Packages**: `greetd`, `greetd-tuigreet`.
- **Status**: active.

### waybar: stable battery, notification panel below the bar (15/12/2026)
- **Battery**: a click switched to `format-alt` (`{icon}{capacity}%`, no space), which made
  the icon look smaller. `format-alt` removed (clicking no longer changes anything); space
  added in `format-full`.
- **Notification panel**: opened on the right edge in « vertical » mode, it ignored the top
  bar and covered it. It is now opened in « top bar » mode
  (`qs ipc call sidepanel toggleAt <screen> top <width − 30> 31`, 31 px = waybar height):
  Quickshell places it 4 px below the bar. Right side and reduced height through the
  panel's existing settings (Settings → Side panel: PANEL SIDE = right, HEIGHT = 85 %),
  written to `~/.config/quickshell/state/sidepanel-state.json`. Panel code unchanged.
- **« Settings » icon with 5 %**: it is the screen brightness (`backlight` module, Font
  Awesome sun icon), nothing to change.
- **Repository files**: `.config/waybar/config.jsonc`, `.config/waybar/notifications.sh`.
- **Outside the repository**: `~/.config/quickshell/state/sidepanel-state.json` (the state/
  folder is ignored by git; editable through the settings UI).
- **Packages**: none.
- **Status**: active.

### Leftover AUR build orphans removed (15/12/2026)
- **Finding**: after the package cleanup, `pacman -Qdtq` still listed `meson` (build tool
  installed on 14/12 to build mpvpaper) and `mpvpaper-debug`; `yay-bin-debug` (yay debug
  symbols, installed explicitly) was useless.
- **What**: `pacman -Rns meson mpvpaper-debug yay-bin-debug`, which also removed `ninja` and
  `python-tqdm`. No orphans left (`pacman -Qdtq` empty).
- **Dropped (15/12/2026)**: `meson`, `mpvpaper-debug`, `yay-bin-debug`, `ninja`,
  `python-tqdm` (none was in packages.txt).
- **Repository files / outside the repository**: none. **Packages**: none added.
- **Status**: done.

### Wallpapers: the repository's `wallpapers/` folder, random wallpaper at startup (15/12/2026)
- **What**:
  - 43PR's original wallpaper (`wallhaven-k8jvm7.jpg`) removed from the repository; new
    `wallpapers/` folder (empty, `.gitkeep`) where you add your own wallpapers;
  - `~/Pictures/Wallpapers` (folder read by the Super+W picker, `config.json`) becomes a link
    to `~/dotfiles/wallpapers`: the picker shows these wallpapers, without being changed;
  - at startup, `wallpaper-random.sh` (replaces `wallpaper-restore.sh` in hyprland.lua's
    startup) picks a random image (jpg, jpeg, png, webp; no video or GIF, for the battery;
    never the same one twice in a row when there is a choice) and applies it with the
    picker's `commands.sh`, « fade » transition: the lock screen (`last-wallpaper`) and the
    matugen colors (theme script) follow;
  - empty folder: `wallpaper-restore.sh` puts back the last wallpaper. Until personal wallpapers
    are added, the old one is kept outside the repository:
    `~/Pictures/ancien-fond-43PR-wallhaven-k8jvm7.jpg`.
- **Tested**: empty folder (last wallpaper kept) and folder with an image (image set,
  `state.json` and `last-wallpaper` updated); test image removed afterwards.
- **Warning**: the repository is public, so are the wallpapers in `wallpapers/`.
- **Repository files**: `.config/hypr/scripts/wallpaper-random.sh`,
  `.config/hypr/hyprland.lua`, `wallpapers/.gitkeep`, `wallhaven-k8jvm7.jpg` (deleted).
- **Outside the repository**: link `~/Pictures/Wallpapers` → `~/dotfiles/wallpapers`; link
  `~/.config/hypr/scripts/wallpaper-random.sh` (a new `.config` file must be linked by hand,
  or by `install.sh` during a reinstall).
- **Packages**: none.
- **Status**: active.

### Reinstall scripts `pre-install.sh` and `post-install.sh` (15/12/2026)
- **What**: the copy-paste commands of the Reinstall section become two scripts:
  `pre-install.sh` (before `install.sh`: fstab, snapper + snap-pac, zram) and
  `post-install.sh` (after: `.zprofile` / launcher / `raccourcis` / `outils` links,
  wallpaper link, Quickshell panel settings, colors, default apps, hypridle, noreply git
  identity, PAM login + gnome-keyring, greetd + tuigreet). Every system step is explained and
  confirmed; every step first checks whether it is already done.
- **Why this order**: `install.sh` installs all of `packages.txt` (AUR included, builds yay
  by itself); snapper must be configured before, so that snap-pac finds its config.
- **Tested**: syntax of both scripts; `post-install.sh` run on this machine: nothing to
  change, no question asked (everything already in place).
- **Repository files**: `pre-install.sh`, `post-install.sh`, `modifications.md` (Reinstall).
- **Packages / outside the repository**: none.
- **Status**: active.

### Public zenbook-dotfiles repository: generated bilingual documentation (15/12/2026)
- **What**:
  - new public repository `Sac2Riz/zenbook-dotfiles` (full history kept, 43PR credited);
    the whole history was checked before publishing: no token, password, Wi-Fi name, key or
    personal e-mail address (commit authors: `noreply` addresses or 43PR's public
    contributors);
  - `README.md` (English, GitHub home page) and `README.fr.md`: overview, installation (Arch
    base, `pre-install.sh`, `install.sh`, `post-install.sh`), wallpapers, making changes,
    privacy, credits (43PR/dotfiles, cooxeo/waybar-config); `LICENSE`: 43PR's MIT + a line
    for the changes;
  - files generated by `aide/generer-docs.sh`, run before each commit by the
    `.githooks/pre-commit` hook (`core.hooksPath`, enabled by `post-install.sh`):
    `raccourcis.md` / `keybinds.md` (`raccourcis --markdown [--en]`) and `logiciels.md` /
    `packages.md` (`outils --markdown [--en]`);
  - English: `aide/raccourcis.en.txt` (same structure as raccourcis.txt),
    `aide/hyprland.en.txt` (Hyprland descriptions), `aide/outils.en.txt` (software); a
    missing translation is reported by the generator;
  - `changes.md`: English translation of this journal, kept up to date with it;
  - `AIDE-MEMOIRE.md` deleted: its content is in raccourcis.md (« Démarrage et veille » and
    « Commandes : paquets » sections added to raccourcis.txt);
  - removed: 43PR's presentation (`docs/README.*.md` in 7 languages, `assets/banner.png`,
    `assets/desktop.png`), which described the original config.
- **Fixes along the way**: « quit Hyprland » description (back to the login screen, no
  longer to the terminal); « click on the battery » line (no effect since `format-alt` was
  removed); `gvfs`, `ffmpegthumbnailer`, `slurp` (Thunar and OCR are gone); a `! command | …`
  line is no longer taken for a warning.
- **Arch base**: « Base system packages » entry added at the top of the journal; `outils` no
  longer reports any untracked package.
- **Repository files**: `README.md`, `README.fr.md`, `changes.md`, `raccourcis.md`,
  `keybinds.md`, `logiciels.md`, `packages.md`, `LICENSE`, `aide/generer-docs.sh`,
  `.githooks/pre-commit`, `aide/*.en.txt`, `aide/aide_commun.py`, `bin/raccourcis`,
  `bin/outils`, `aide/raccourcis.txt`, `aide/outils.txt`, `post-install.sh`, `CLAUDE.md`.
- **Outside the repository**: `git config core.hooksPath .githooks` (local repository
  config); remote `origin` → `Sac2Riz/zenbook-dotfiles`, `upstream` → `43PR/dotfiles`
  (read only).
- **Packages**: none.
- **Status**: active.

### Markdown file names in lowercase, « personal addition » (15/12/2026)
- **What**:
  - `MODIFICATIONS.md`, `CHANGES.md`, `RACCOURCIS.md`, `KEYBINDS.md`, `LOGICIELS.md`,
    `PACKAGES.md` renamed in lowercase (`modifications.md`, `changes.md`…); every reference
    updated (READMEs, scripts, generator, hook, CLAUDE.md, journal). Still uppercase:
    `README.md`, `README.fr.md`, `LICENSE` and `CLAUDE.md` (name required by Claude Code);
  - Origin column of logiciels.md / packages.md: the old label (with the first name) becomes « personal
    addition » / « ajout personnel » (and « … (journal) »). The `packages.txt` section is
    renamed afterwards (next entry).
- **Repository files**: the six renamed files, `bin/outils`, `aide/generer-docs.sh`,
  `.githooks/pre-commit`, `README.md`, `README.fr.md`, `CLAUDE.md`, `post-install.sh`, and
  the comments that mentioned the journal.
- **Packages / outside the repository**: none.
- **Status**: active.

### Documentation in `docs/`, first name removed from the repository (15/12/2026)
- **What**:
  - `README.fr.md`, `modifications.md`, `changes.md`, `raccourcis.md`, `keybinds.md`,
    `logiciels.md`, `packages.md` moved into `docs/`; still at the root: `README.md` (GitHub
    home page), `LICENSE` and `CLAUDE.md` (Claude Code reads it at the root). README links
    fixed (`docs/…` from the root, `../` from docs/); the generator writes into `docs/` and
    `outils` reads `docs/modifications.md`;
  - `# Ajouts Kévin` section of `packages.txt` renamed `# Ajouts personnels` (and read under
    that name by `outils`); « ajout Kévin » / « (Kévin) » comments in configs and scripts
    became « ajout personnel »; in the journal, « the owner ». The first name no longer
    appears in the current files (it remains in the old git history).
- **Checked**: `hyprctl reload` without errors; docs regenerated, 22 « personal addition »
  packages, none untracked; relative links of the docs/ files; script syntax.
- **Repository files**: `docs/` (moved files), `README.md`, `CLAUDE.md`, `packages.txt`,
  `bin/outils`, `bin/raccourcis`, `aide/generer-docs.sh`, `aide/*.txt`, `.githooks/pre-commit`,
  `install.sh`, `pre-install.sh`, `post-install.sh`, `.gitignore`, comments in
  `.config/hypr/`, `.config/waybar/`, `.config/43pr/`, `BarBus.qml`,
  `system/etc/greetd/config.toml`.
- **Packages / outside the repository**: none.
- **Status**: active.

### Boot: `qiuet` typo fixed to `quiet` (15/12/2026)
- **Finding**: `/proc/cmdline` ended with `rw qiuet`: an unknown option, ignored by the
  kernel, so the boot was not quiet. Typo from the base install, in the systemd-boot entry
  `arch.conf`.
- **What**: `qiuet` → `quiet` in `/boot/loader/entries/arch.conf` (original kept as
  `arch.conf.avant-quiet`, ignored by systemd-boot, which only reads `.conf` files).
- **Checked**: the copy of the entry contains `quiet`; takes effect at the next boot
  (`cat /proc/cmdline`). Intel microcode is loaded by mkinitcpio's `microcode` hook (no
  `initrd /intel-ucode.img` line needed).
- **Repository files**: `system/boot/loader/entries/arch.conf` (reference copy).
- **Outside the repository**: `/boot/loader/entries/arch.conf`.
- **Packages**: none.
- **Status**: active.

### README: screenshot, translation link repaired (15/12/2026)
- **What**: screenshot added by the owner through GitHub's web editor. The `<img>` placed
  right above the language link, without a blank line, made that link read as raw HTML (not
  clickable): title, then language links, then screenshot, separated by blank lines; alt
  text « Desktop screenshot ». Line break after the cooxeo credit: a single newline is
  ignored in Markdown, replaced by a blank line (new paragraph). Rendering checked with
  GitHub's Markdown API. Same fix for the screenshot added afterwards to
  `docs/README.fr.md` (alt text « Capture d'écran du bureau »).
- **Repository files**: `README.md`, `docs/README.fr.md`.
- **Packages / outside the repository**: none.
- **Status**: active.

### Lighter READMEs, modeled on 43PR's (15/12/2026)
- **What**: `README.md` and `docs/README.fr.md` rewritten: centered header (title, tagline,
  Hyprland 0.57 badge only, Features · Keybinds · Installation · Documentation navigation,
  languages), screenshot, 7 features, table of 14 essential keybindings (the rest folded in
  « More keybinds », with the link to the full list), install in 5 commands (Arch base
  folded), one line of documentation links, credits. Removed: « Making changes »,
  « Privacy », generator and wallpaper details (the rules stay in CLAUDE.md, the details in
  this journal).
- **Note**: the README's two keybinding tables are written by hand (the full list is
  generated): update them if one of these keybindings changes.
- **Checked**: rendered with GitHub's Markdown API (tables, folded blocks, alert, relative
  links).
- **Repository files**: `README.md`, `docs/README.fr.md`.
- **Packages / outside the repository**: none.
- **Status**: active.

### Keybindings: arrows, Super+L, Print Screen; Super+X and Super+Shift+E removed (15/12/2026)
- **What**:
  - arrow navigation instead of H/J/K/L: Super+← ↑ → ↓ (focus), Super+Shift+arrows (move),
    Super+Ctrl+arrows (resize);
  - lock: Super+L (instead of Super+Tab, now free);
  - screenshots: Print (full screen) and Shift+Print (area), instead of Delete and
    Shift+Delete;
  - removed: Super+X (next keyboard layout: only one layout, fr) and Super+Shift+E (quit
    Hyprland without confirmation, next to Super+E); log out from the power menu Super+².
- **Why**: Hyprland grabbed Delete: it no longer deleted anything in applications (text,
  files in yazi). Arrows are more natural than H/J/K/L (a Vim habit), which frees L for the
  lock.
- **Details**: defaults also changed in Quickshell's Settings → Keybinds page (lock,
  screenshots, « KB LAYOUT » line removed, fixed keybindings shown as arrows);
  `state/binds.lua` does not exist, so no saved value overrides them. The generator shows
  the ← ↑ → ↓ arrows.
- **Checked**: `hyprctl reload` without errors; `hyprctl binds`: Print, Shift+Print, Super+L
  and the 12 arrow keybindings present; Delete, Super+X, Super+Shift+E, Super+H and
  Super+Tab absent. Print Screen key to be confirmed by a test.
- **Repository files**: `.config/hypr/keybinds.lua`, `.config/hypr/hypridle.conf` (comment),
  `.config/quickshell/modules/settings/pages/KeybindsPage.qml`, `bin/raccourcis`,
  `README.md`, `docs/README.fr.md`.
- **Packages / outside the repository**: none.
- **Status**: active.

### Super+F2: only the software used directly (15/12/2026)
- **What**: optional 5th column `auto` in `aide/outils.txt` for background packages and
  dependencies (services, drivers, firmware, fonts, themes, libraries, tools called by other
  tools: grim, slurp, fd, ripgrep, matugen, pipewire…). Super+F2 (`outils`) now only shows
  the 27 programs launched by hand or interacted with (Hyprland, Quickshell, waybar, kitty,
  yazi, wlctl, bluetui, wiremix, Firefox, VS Code, git, snapper, sudo…); 78 hidden. An
  untracked package, or one missing from outils.txt, is always shown.
- **See everything**: `outils --tout` (added to the command help). `docs/logiciels.md` /
  `docs/packages.md` stay a complete inventory: software used directly first, then the 78
  others in a folded « Background packages and dependencies » section.
- **Along the way**: grim description fixed (Print Screen key, no longer Delete).
- **Repository files**: `bin/outils`, `aide/outils.txt`, `aide/outils.en.txt`,
  `aide/raccourcis.txt`, `aide/raccourcis.en.txt`, `CLAUDE.md`.
- **Packages / outside the repository**: none.
- **Status**: active.

### cowsay and momoisay; local `pkgbuilds/` packages (15/12/2026)
- **What**:
  - `cowsay` (official extra repository): a cow says the given text;
  - `momoisay` 1.1.1 (https://github.com/Mon4sm/momoisay, GPL-3): like cowsay, with Momoi from
    Blue Archive (`-a` animation, `-f` freestyle, any key to quit). Neither in the
    repositories nor in the AUR: local PKGBUILD `pkgbuilds/momoisay/PKGBUILD` that builds the
    released version from source (sha256 checked, Arch build flags, no `-debug` package) into
    a real pacman package, instead of the author's installer (copies a prebuilt binary into
    /usr/local/bin, unknown to pacman).
- **Reinstall**: `post-install.sh`, step 10: builds (makepkg, outside the repository, no
  privileges) then installs (`pacman -U`, confirmed) every missing `pkgbuilds/` package.
  `cowsay` is in packages.txt (installed by install.sh).
- **outils**: a `pkgbuilds/` package is recognized as « personal addition · local PKGBUILD »
  (not AUR); logiciels.md / packages.md legend completed.
- **Checked**: `pacman -Q cowsay momoisay`; `cowsay test`; momoisay tested before install
  (bubble and drawing); no orphans; Super+F2 shows them.
- **Repository files**: `pkgbuilds/momoisay/PKGBUILD`, `post-install.sh`, `packages.txt`,
  `bin/outils`, `aide/outils.txt`, `aide/outils.en.txt`, `.gitignore`.
- **Outside the repository**: `/usr/bin/momoisay` (pacman package).
- **Packages**: `cowsay` `momoisay`
- **Status**: active.

### Tip of the day, Momoi (Super+Shift+M, screensaver), `maj` command (15/12/2026)
- **Tip of the day**: `bin/astuce` picks a random line of `docs/raccourcis.md` (keybinding or
  command, with its section) and has a cowsay character say it (14 chosen animals). Run by
  `.zshrc` when each terminal opens, except in VS Code's terminal and outside a terminal
  (`-t 1`). `astuce yazi`: a tip on a topic. 25 ms. `PERL_UNICODE=SDA`: cowsay counts
  characters (é, →), not bytes, so the bubble is aligned.
- **Super+Shift+M**: animated Momoi (`momoisay -a`) in a floating, centered 900×600 kitty;
  any key or Super+Shift+M closes it (`scripts/momoi.sh fenetre`, `momoi` rule).
- **Screensaver**: after 10 min idle, hypridle opens « freestyle » Momoi (`momoisay -f`) in
  fullscreen (`momoi.sh veille`, `momoi-veille` rule); `on-resume` closes it at the slightest
  activity (keyboard, touchpad, mouse). Also closed right before the lock (15 min): no
  animation behind the locked screen. Disabled during videos (players inhibit idle).
- **`maj`**: Arch news (`yay -Pw`) then confirmation, `yay -Syu`, result said by cowsay
  (number of changed packages, or a dragon on failure), list of `.pacnew` files in /etc, and
  a reboot warning if the kernel changed (running kernel's modules gone).
- **Checked**: `hyprctl configerrors` empty; windows tested live (fullscreen 1920×1080 then
  closed; floating 900×600 then closed); hypridle restarted, 4 rules loaded; `maj` messages
  and checks (kernel, .pacnew) tested without running the update; tip shown in a real
  terminal, absent outside a terminal.
- **To test by the owner**: the screensaver after 10 min and closing it with the touchpad; a
  real update with `maj`.
- **Repository files**: `bin/astuce`, `bin/maj`, `.config/.zshrc`,
  `.config/hypr/scripts/momoi.sh`, `.config/hypr/rules.lua`, `.config/hypr/keybinds.lua`,
  `.config/hypr/hypridle.conf`, `post-install.sh`, `aide/raccourcis.txt`,
  `aide/raccourcis.en.txt`, `aide/hyprland.en.txt`, `README.md`, `docs/README.fr.md`.
- **Outside the repository**: links `~/.local/bin/astuce`, `~/.local/bin/maj` (created by
  post-install.sh) and `~/.config/hypr/scripts/momoi.sh`.
- **Packages**: none (cowsay and momoisay already installed).
- **Status**: active.

### Arch update guide (Super+F3) (15/12/2026)
- **What**: `docs/mise-a-jour.md` (and its translation `docs/updating.md`), written by hand:
  when to update, before (close apps, optional snapshot), updating (`maj`, Arch news,
  questions, never interrupt, golden rule: no partial upgrade), after (check the pre/post
  snapshots, reboot, `hyprctl configerrors`, .pacnew, orphans, do not empty the cache),
  troubleshooting (Ctrl+Alt+F2 console, `journalctl`, rollback with `snapper undochange`,
  the kernel case: `/boot` outside snapshots → reinstall the old kernel from the cache, Arch
  USB stick). 22 checkable steps, exact commands.
- **Super+F3**: `bin/guide-maj` renders the guide in color in `less` (q to quit), in the same
  floating window as Super+F1 / F2; `guide-maj --en`: English version. Links added in the
  READMEs (documentation and keybinding table).
- **Checked**: `hyprctl configerrors` empty; window tested (floating 1100×650, guide shown);
  GitHub rendering of both guides (22 checkboxes, 10 command blocks); translation of the
  keybinding description present.
- **Repository files**: `docs/mise-a-jour.md`, `docs/updating.md`, `bin/guide-maj`,
  `.config/hypr/keybinds.lua`, `aide/hyprland.en.txt`, `aide/raccourcis.txt`,
  `aide/raccourcis.en.txt`, `post-install.sh`, `README.md`, `docs/README.fr.md`, `CLAUDE.md`.
- **Outside the repository**: link `~/.local/bin/guide-maj` (created by post-install.sh).
- **Packages**: none.
- **Status**: active.

### Personal wallpapers added (15/12/2026)
- **What**: 23 images (jpg, png, webp; 1920×1080 to 8736×4896; 61 MB) copied from the `bg`
  folder of an external drive into `wallpapers/`, mode 644 (the NTFS drive marked them
  executable). Pushed with git from the PC: the GitHub website refuses browser uploads above
  25 MB per file (no image comes close; git accepts up to 100 MB per file).
- **Checked**: types and dimensions with `file` (ImageMagick lacks its JPEG/PNG modules,
  optional on Arch); `wallpaper-random.sh` picks one of these images (wallpaper and colors
  changed). 43PR's old wallpaper (`~/Pictures/ancien-fond-43PR-…`) is no longer used.
- **Repository files**: `wallpapers/*` (23 images).
- **Packages / outside the repository**: none.
- **Status**: active.

### External drives: waybar icon, ~/Disques and yazi (g m), `ejecter` command (15/12/2026)
- **Finding**: a plugged-in drive was mounted by udiskie, but in
  `/run/media/<user>/<identifier>` (unnamed NTFS drive), which yazi does not show; no easy
  way to unmount it.
- **What**:
  - udiskie started with `--smart-tray --appindicator`: icon in waybar's tray, only while a
    drive is plugged in; click: open, unmount, eject. waybar only shows AppIndicator icons:
    `libayatana-appindicator` (supported by udiskie 2.8; the old `libappindicator-gtk3` is no
    longer in the repositories);
  - link `~/Disques` → `/run/media/$USER` (visible in yazi, Super+E) and yazi shortcut `g m`
    (`.config/yazi/keymap.toml`, new file linked by hand);
  - `bin/ejecter`: lists mounted drives, `udiskie-umount -a -d` (unmount + power off), then
    « safe to unplug »; help message if a file is still open.
- **Checked**: `pacman -Q libayatana-appindicator`; AyatanaAppIndicator3 Python module
  importable; udiskie restarted (through Hyprland): icon registered with the tray watcher
  (Quickshell), status « Active », icon « drive-removable-media-usb-panel »; drive still
  mounted; yazi starts without config errors; `~/Disques` shows the drive;
  `hyprctl configerrors` empty. `ejecter` not run (it would have unmounted the drive).
- **To confirm by the owner**: the icon visible in waybar and its menu.
- **Repository files**: `.config/hypr/hyprland.lua`, `.config/yazi/keymap.toml`, `bin/ejecter`,
  `post-install.sh`, `packages.txt`, `aide/outils.txt`, `aide/outils.en.txt`,
  `aide/raccourcis.txt`, `aide/raccourcis.en.txt`.
- **Outside the repository**: links `~/Disques`, `~/.local/bin/ejecter` (created by
  post-install.sh), `~/.config/yazi/keymap.toml` (created by install.sh on a reinstall).
- **Packages**: `libayatana-appindicator`
- **Status**: active.

### Folders opened in a visible window: « target is busy » when unmounting (15/12/2026)
- **Finding**: « target is busy » when unmounting the drive from the udiskie icon. Cause: two
  **invisible** yazi processes open on the drive (16:33 and 16:42), launched by `xdg-open`
  (udiskie's « Open »). yazi being the default application for folders (`yazi.desktop`,
  since the package cleanup), `xdg-open` started it without a terminal (it ignores
  `Terminal=true`): windowless processes, attached to tty1. Any app opening a folder
  (Firefox « Show in folder »…) had the same flaw.
- **What**: `yazi-kitty.desktop` entry (`kitty -e yazi %f`, hidden from the launcher) set as
  the default application for folders (`xdg-mime default yazi-kitty.desktop inode/directory`,
  also in post-install.sh).
- **Checked**: `xdg-mime query default inode/directory` → yazi-kitty.desktop;
  `desktop-file-validate` without errors; `xdg-open` on a folder → visible kitty window
  « Yazi: … » (yazi on a real terminal), closed afterwards.
- **Repository files**: `home/.local/share/applications/yazi-kitty.desktop`, `post-install.sh`.
- **Outside the repository**: link `~/.local/share/applications/yazi-kitty.desktop`,
  `~/.config/mimeapps.list` (`inode/directory=yazi-kitty.desktop`).
- **Packages**: none.
- **Status**: active.

### Wallpaper picker (Super+W): opens on the current wallpaper (15/12/2026)
- **Finding**: the picker (restarted at each Super+W) always sat on the middle tile of the
  list (`centerOnStart`), whatever the current wallpaper.
- **What**: it reads `~/.cache/43pr/last-wallpaper` (written by `commands.sh`, so by the
  picker and by the startup random wallpaper), looks for that image in the list (path, else
  file name) and opens on its tile (cell and lane computed when there are 2 lanes); image not
  found: middle, as originally. Only change to 43PR's picker (requested by the owner).
- **Checked**: the picker loads without QML errors (« Configuration Loaded »). Selected tile
  to be confirmed visually by the owner.
- **Noticed along the way**: the .webp wallpaper's thumbnail is not shown (Qt without its
  WebP module: `qt6-imageformats` package); « Quickshell built against Qt 6.12.0 » warning
  (official package, rebuilt by Arch: fixed by an upcoming update).
- **Repository files**: `.config/quickshell/modules/wallpapers/shell.qml`.
- **Packages / outside the repository**: none.
- **Status**: active.

### WebP thumbnails in the wallpaper picker: qt6-imageformats (15/12/2026)
- **Finding**: « Unsupported image format » for the `qFEXUIo61J.webp` thumbnail: Qt has no
  WebP module without `qt6-imageformats` (the wallpaper itself worked, awww reads WebP).
- **What**: `qt6-imageformats` installed (WebP, TIFF, TGA, WBMP, ICNS modules).
- **Checked**: picker restarted: no more decoding errors, « Configuration Loaded ».
- **Repository files**: `packages.txt`, `aide/outils.txt`, `aide/outils.en.txt`.
- **Packages**: `qt6-imageformats`
- **Status**: active.

### Tip of the day: always the cow (15/12/2026)
- **What**: `bin/astuce` no longer picks one of 14 characters at random, but always uses the
  cow (cowsay's default character), as requested by the owner.
- **Checked**: three tips in a row, all with the cow.
- **Repository files**: `bin/astuce`.
- **Packages / outside the repository**: none.
- **Status**: active.

### Wallpaper picker: the keyboard is no longer disturbed by the pointer (15/12/2026)
- **Finding**: with the keyboard, ← sometimes went right and Enter applied another wallpaper
  than the chosen one. Likely cause: in the picker, the tile under the pointer becomes the
  selected tile (without scrolling the strip); on the touchpad, a light touch moved the
  selection under the pointer, then the arrows started from that tile and Enter applied it.
- **What**: after a navigation key, hovering no longer changes the selection until the
  pointer moves more than 12 px; the first hover event (pointer already on the strip when it
  opens) selects nothing. Click and wheel unchanged.
- **Checked**: the picker loads without errors; keyboard navigation and validation
  confirmed by the owner.
- **Repository files**: `.config/quickshell/modules/wallpapers/shell.qml`.
- **Packages / outside the repository**: none.
- **Status**: active.

### Git identity asked by post-install.sh, link to the install guide (15/12/2026)
- **Finding**: step 7 of `post-install.sh` set the repository's git identity to the
  owner's: anyone reinstalling from this repository would have signed their commits with
  the owner's name.
- **What**: step 7 keeps an identity that is already set; otherwise it asks for the name
  and address (empty Enter = skip) and, if nothing is typed, prints the `git config`
  commands to type later. README.md and docs/README.fr.md link to the step-by-step install
  guide (https://sac2riz.github.io/zenbook-install-guide/).
- **Checked**: `bash -n`; step 7 tested in a temporary repository (already set, typed,
  empty Enter). No other personal data in the scripts or in system/.
- **Repository files**: `post-install.sh`, `README.md`, `docs/README.fr.md`.
- **Packages / outside the repository**: none.
- **Status**: active.

### Two leftovers from 43PR removed: Spotify path and Python cache (15/12/2026)
- **Finding**: `.config/spicetify/config-xpui.ini` pointed `prefs_path` to the upstream
  author's home folder (`/home/rp34/...`), and a compiled Python file
  (`.config/quickshell/scripts/__pycache__/spotify_cdp.cpython-314.pyc`) was tracked from
  before `__pycache__/` was added to `.gitignore`.
- **What**: `prefs_path` is left empty (spicetify then finds the Spotify prefs file by
  itself); the `.pyc` is removed from tracking (`git rm --cached`), `__pycache__/` stays
  ignored.
- **Repository files**: `.config/spicetify/config-xpui.ini`,
  `.config/quickshell/scripts/__pycache__/spotify_cdp.cpython-314.pyc` (untracked).
- **Packages / outside the repository**: none.
### Momoi screensaver: idle actions no longer triggered (16/12/2026)
- **Finding**: no Momoi, no lock, no screen off, no suspend. hypridle log: every 10 min
  « Idled » then « Resumed » in the same second. Cause (tested with a separate hypridle): on
  Hyprland 0.57, **opening and closing a window count as activity** (with or without focus;
  `hyprctl dispatch` alone does not). The Momoi window thus woke hypridle, which closed it
  at once and reset every timer: a 10 min loop, the next steps never came.
- **What**:
  - `momoi.sh veille` opens Momoi then, 1.5 s later, starts a **watcher** (second hypridle,
    `hypr/momoi-veille.conf`): any activity → `momoi.sh reveil` (closes Momoi); 5 more
    minutes → `momoi.sh verrou` (closes Momoi, locks). No screensaver if already locked.
  - `hypridle.conf`: delays recomputed (the timer restarts when Momoi opens and closes):
    600 Momoi, 900 fallback lock, 900 screen off, 2700 suspend → in real time 10 min,
    15 min, 30 min, 1 h.
  - `LockHost.qml`: `qs ipc call lock isLocked` command (true/false).
- **Checked**: `isLocked` → false; hypridle restarted (4 rules); watcher tested 3 times with
  short delays and a simulated lock: Momoi closed, lock, watcher stopped, no false wake-up.
  `hyprctl configerrors` empty.
- **Fix (same day)**: Momoi did not close on a gesture (Super+Q needed). Log of a test
  watcher: « Skipping onResumed: onTimeout was inhibited »: hypridle **ignores `on-resume` of
  a rule without `on-timeout`**. The 1 s rule got `on-timeout = true` (does nothing).
  Checked: simulated gesture (a window opening) → Momoi closed, watcher stopped. Real
  gesture: to be confirmed by the owner.
- **Repository files**: `.config/hypr/scripts/momoi.sh`, `.config/hypr/momoi-veille.conf`
  (new), `.config/hypr/hypridle.conf`, `.config/quickshell/modules/lock/LockHost.qml`.
- **Outside the repository**: link `~/.config/hypr/momoi-veille.conf`.
- **Packages**: none.
- **Status**: active.

---

## Reinstall

On a fresh Arch Linux install (btrfs with the `@`, `@home`, `@log`, `@pkg`, `@snapshots`
subvolumes; base packages: see README.md):

```sh
sudo pacman -S --needed git
git clone https://github.com/Sac2Riz/zenbook-dotfiles.git ~/dotfiles
cd ~/dotfiles
./pre-install.sh     # fstab (subvolid), snapper + snap-pac, zram
./install.sh         # 43PR installer: packages.txt (AUR included), .config links, services
./post-install.sh    # links, wallpapers, settings, default apps, PAM, greetd
# reboot, then in the session:
gh auth login        # GitHub.com, HTTPS, browser: the token goes to the keyring
gh auth status       # must show (keyring)
```

Both scripts explain and confirm every system step, and can be run again (each step checks
whether it is already done). The details of each step are in the entries above and as
comments in the scripts.

**Rule for future changes**: any new reinstall step goes into `pre-install.sh` or
`post-install.sh` (no longer as a command to copy here).
