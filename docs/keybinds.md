# Keybindings

🇬🇧 [English](keybinds.md) · 🇫🇷 [Français](raccourcis.md)

> Generated automatically by `aide/generer-docs.sh` (git pre-commit hook): do not edit by hand.

All keybindings of this setup (French AZERTY keyboard). Same content as **Super+F1** (`raccourcis` command). Hyprland keybindings are read from the config itself; the other sections come from `aide/raccourcis.en.txt`.

## Contents

- [Hyprland · apps and Quickshell](#hyprland--apps-and-quickshell)
- [Hyprland · windows](#hyprland--windows)
- [Hyprland · workspaces (top row, without Shift)](#hyprland--workspaces-top-row-without-shift)
- [Hyprland · session](#hyprland--session)
- [Hyprland · screenshots](#hyprland--screenshots)
- [Hyprland · sound, screen, media](#hyprland--sound-screen-media)
- [ZenBook special keys](#zenbook-special-keys)
- [kitty (terminal)](#kitty-terminal)
- [yazi (terminal file manager)](#yazi-terminal-file-manager)
- [Firefox](#firefox)
- [VS Code](#vs-code)
- [Top bar (waybar)](#top-bar-waybar)
- [wiremix (sound)](#wiremix-sound)
- [wlctl (Wi-Fi)](#wlctl-wi-fi)
- [bluetui (Bluetooth)](#bluetui-bluetooth)
- [Discord](#discord)
- [Claude Code](#claude-code)
- [Startup and sleep](#startup-and-sleep)
- [Commands: packages](#commands-packages)
- [Commands: snapper snapshots](#commands-snapper-snapshots)
- [Commands: GitHub (gh)](#commands-github-gh)
- [Commands: ~/dotfiles repository](#commands-dotfiles-repository)
- [Commands: Wi-Fi (nmcli)](#commands-wi-fi-nmcli)

## Hyprland · apps and Quickshell

| Keys | Action |
|---|---|
| Super+T | terminal (kitty) |
| Super+D | application launcher |
| Super+S | side panel |
| Super+E | file manager (yazi) |
| Super+B | default browser (Firefox) |
| Super+I | Quickshell settings |
| Super+W | pick a wallpaper |
| Super+Shift+C | color picker |
| Super+: | light / dark theme |
| Super+C | notes and reminders |
| Super+Shift+W | show / hide the bar (waybar) |
| Super+V | clipboard history |
| Super+F1 | keybindings cheat sheet (search) |
| Super+F2 | installed software and what it does (search) |
| Super+F3 | Arch update guide (steps, snapshots, troubleshooting) |

## Hyprland · windows

| Keys | Action |
|---|---|
| Super+Q | close the window |
| Super+F | fullscreen |
| Super+O | window opacity |
| Super+left click (drag) | move the window with the mouse |
| Super+right click (drag) | resize the window with the mouse |
| Super+Ctrl (hold + drag) | move the window (hold, slide one finger on the touchpad) |
| Super+Alt (hold + drag) | resize the window (hold, slide one finger on the touchpad) |
| Super+Space | floating window (toggle; centered, 70 % of the screen) |
| Super+← | focus the window on the left |
| Super+↓ | focus the window below |
| Super+↑ | focus the window above |
| Super+→ | focus the window on the right |
| Super+Shift+← | move the window left |
| Super+Shift+↓ | move the window down |
| Super+Shift+↑ | move the window up |
| Super+Shift+→ | move the window right |
| Super+Ctrl+← | resize: narrower |
| Super+Ctrl+→ | resize: wider |
| Super+Ctrl+↑ | resize: shorter |
| Super+Ctrl+↓ | resize: taller |
| Super+Shift+M | animated Momoi (momoisay) in a floating window; any key to close |

## Hyprland · workspaces (top row, without Shift)

| Keys | Action |
|---|---|
| Super+& | go to workspace 1 |
| Super+Shift+& | send the window to workspace 1 |
| Super+é | go to workspace 2 |
| Super+Shift+é | send the window to workspace 2 |
| Super+" | go to workspace 3 |
| Super+Shift+" | send the window to workspace 3 |
| Super+' | go to workspace 4 |
| Super+Shift+' | send the window to workspace 4 |
| Super+( | go to workspace 5 |
| Super+Shift+( | send the window to workspace 5 |
| Super+- | go to workspace 6 |
| Super+Shift+- | send the window to workspace 6 |
| Super+è | go to workspace 7 |
| Super+Shift+è | send the window to workspace 7 |
| Super+\_ | go to workspace 8 |
| Super+Shift+\_ | send the window to workspace 8 |
| Super+ç | go to workspace 9 |
| Super+Shift+ç | send the window to workspace 9 |
| Super+à | go to workspace 10 |
| Super+Shift+à | send the window to workspace 10 |

## Hyprland · session

| Keys | Action |
|---|---|
| Super+L | lock the screen |
| Super+² | power menu (sleep, reboot, shut down…) |

## Hyprland · screenshots

| Keys | Action |
|---|---|
| Print | full-screen screenshot (Pictures/Screenshots + clipboard) |
| Shift+Print | screenshot of an area |

## Hyprland · sound, screen, media

| Keys | Action |
|---|---|
| Super+wheel ↓ | magnifier: zoom out |
| Super+wheel ↑ | magnifier: zoom in |
| Super+− (numpad) | magnifier: zoom out |
| Super++ (numpad) | magnifier: zoom in |
| Brightness + (Fn+F5) | screen brightness + |
| Brightness − (Fn+F4) | screen brightness − |
| Volume + (Fn+F3) | volume + |
| Volume − (Fn+F2) | volume − |
| Mute key | mute / unmute sound |
| Play key | play / pause |
| Next key | next track |
| Previous key | previous track |
| Super+M | mute / unmute microphone |
| Mic mute key | mute / unmute microphone |

## ZenBook special keys

| Keys | Action |
|---|---|
| Fn+F2 / Fn+F3 | volume − / + |
| Fn+F4 / Fn+F5 | screen brightness − / + |
| Fn+F7 | keyboard backlight: 0 → 1 → 2 → 3 → off (handled by the kernel) |
| Caps Lock | capitals AND digits on the top row, without holding Shift (like Windows) |

## kitty (terminal)

| Keys | Action |
|---|---|
| Ctrl+Shift+C | copy |
| Ctrl+Shift+V | paste |
| Shift+Insert | paste the selection |
| Ctrl+Shift+T | new tab |
| Ctrl+Shift+Q | close the tab |
| Ctrl+Shift+→ / Ctrl+Shift+← | next / previous tab |
| Ctrl+Tab / Ctrl+Shift+Tab | next / previous tab |
| Ctrl+Shift+Alt+T | rename the tab |
| Ctrl+Shift+Enter | new window in the tab (split screen) |
| Ctrl+Shift+W | close this window |
| Ctrl+Shift+\] / Ctrl+Shift+\[ | next / previous window |
| Ctrl+Shift+F7 | pick a visible window |
| Ctrl+Shift+L | next window layout |
| Ctrl+Shift+N | new separate kitty window |
| Ctrl+Shift+↑ / Ctrl+Shift+↓ | scroll one line |
| Ctrl+Shift+PgUp / PgDn | scroll one page |
| Ctrl+Shift+Home / End | top / bottom of the scrollback |
| Ctrl+Shift+Z / Ctrl+Shift+X | previous / next command in the scrollback |
| Ctrl+Shift+H | whole scrollback in a pager (then / to search, q to quit) |
| Ctrl+Shift+E | open a link shown on screen (pick by letter) |
| Ctrl+Shift+= | bigger text |
| Ctrl+Shift+- (key 6) | smaller text |
| Ctrl+Shift+Backspace | original text size |
| Ctrl+Shift+U | insert a Unicode character |
| Ctrl+Shift+F11 | fullscreen |
| Ctrl+Shift+F2 | edit the configuration |
| Ctrl+Shift+F1 | kitty documentation |

## yazi (terminal file manager)

| Keys | Action |
|---|---|
| ↑ ↓ (or k j) | previous / next file |
| ← (or h) | parent folder |
| → (or l) | enter the folder |
| gg / G | top / bottom of the list |
| Enter (or o) | open |
| O | open with… (pick the application) |
| Space | select / unselect |
| Ctrl+A / Ctrl+R | select all / invert selection |
| y / x / p | copy / cut / paste |
| P | paste, overwriting |
| d | move to trash |
| D | delete permanently |
| a | create a file (end with / for a folder) |
| r | rename |
| f | filter the displayed files |
| / then n / N | search in the list, next / previous match |
| s | find a file by name (fd) |
| S | search inside files (ripgrep) |
| z | jump to a file or folder (fzf fuzzy search) |
| Z | jump to a frequent folder (zoxide) |
| g h / g c / g d | go to ~ / ~/.config / ~/Downloads |
| g m | go to external drives (~/Disques; added shortcut) |
| . | show / hide hidden files |
| t t | new tab |
| 1 … 9 / \[ \] | go to tab n / previous, next tab |
| ; | run a shell command |
| w | running tasks (copies…) |
| ~ or F1 | help |
| q | quit |

## Firefox

> ⚠️ With AZERTY, digits and punctuation may need Shift; letters are safe.

| Keys | Action |
|---|---|
| Ctrl+T / Ctrl+W | new tab / close the tab |
| Ctrl+Shift+T | reopen the closed tab |
| Alt+1 … Alt+8 / Alt+9 | go to tab 1 … 8 / to the last tab |
| Ctrl+Shift+A | search among open tabs |
| Ctrl+N / Ctrl+Shift+P | new window / private window |
| Ctrl+L or Alt+D | address bar |
| Ctrl+K | search bar |
| Ctrl+F | find in page |
| Ctrl+G / Ctrl+Shift+G | next / previous match |
| Ctrl+R or F5 | reload |
| Ctrl+Shift+R or Ctrl+F5 | reload, bypassing the cache |
| Alt+← / Alt+→ | previous / next page |
| Escape | stop loading |
| Ctrl+= / Ctrl+- / Ctrl+0 | zoom + / − / normal size |
| F11 | fullscreen |
| Ctrl+D | bookmark the page |
| Ctrl+B / Ctrl+Shift+B | bookmarks sidebar / bookmarks toolbar |
| Ctrl+Shift+O | bookmarks library |
| Ctrl+H / Ctrl+Shift+H | history (sidebar / library) |
| Ctrl+Shift+Y | downloads |
| Ctrl+Alt+R | reader view (when the page allows it) |
| Ctrl+M | mute / unmute the tab |
| Ctrl+S / Ctrl+P | save the page / print |
| Ctrl+U | page source |
| Ctrl+Shift+I or F12 | developer tools |
| Ctrl+Shift+Delete | clear recent history |
| Shift+Escape | process manager (resource-hungry tabs) |

## VS Code

> ⚠️ Shortcuts with punctuation (\` / \\ ,) are given for a US keyboard: Ctrl+K Ctrl+S shows the AZERTY equivalent.

| Keys | Action |
|---|---|
| Ctrl+Shift+P or F1 | command palette (everything is in it) |
| Ctrl+P | open a project file |
| Ctrl+, | settings |
| Ctrl+K Ctrl+S | keyboard shortcuts list (also shows their AZERTY version) |
| Ctrl+B | show / hide the sidebar |
| Ctrl+Shift+E / F / G / X | explorer / search / Git / extensions |
| Ctrl+Shift+C | open an external terminal |
| Ctrl+Shift+\` | new integrated terminal |
| Ctrl+S / Ctrl+Shift+S | save / save as |
| Ctrl+W | close the editor |
| Ctrl+Shift+T | reopen the closed editor |
| Ctrl+\\ | split the editor |
| Ctrl+G | go to line… |
| Ctrl+Shift+O | go to a symbol in the file |
| F12 / Shift+F12 | go to definition / show references |
| F2 | rename the symbol |
| Ctrl+Shift+I | format the document |
| Ctrl+F / Ctrl+H | find / replace |
| Ctrl+Shift+F / Ctrl+Shift+H | find / replace in all files |
| Ctrl+D | select the next occurrence (multi-cursor) |
| Shift+Alt+↑ / Shift+Alt+↓ | add a cursor above / below |
| Ctrl+Shift+L | select all occurrences |
| Alt+↑ / Alt+↓ | move the line |
| Ctrl+Shift+K | delete the line |
| Ctrl+/ | comment / uncomment the line |
| Alt+Z | word wrap |
| Ctrl+Space | suggestions |
| Ctrl+. | quick fix |
| Ctrl+K Z | zen mode (Escape Escape to leave) |
| Ctrl+= / Ctrl+- | zoom + / − |

## Top bar (waybar)

| Keys | Action |
|---|---|
| click on Wi-Fi | wlctl in a floating window (2nd click: close) |
| click on Bluetooth | bluetui in a floating window (2nd click: close) |
| click on sound | wiremix in a floating window (2nd click: close) |
| right-click on sound | mute / unmute sound |
| click on the bell | Quickshell notification panel (2nd click: close) |
| right-click on the bell | do not disturb: on / off |
| click on the logo (left) | power menu (shut down, reboot, sleep, log out) |
| hover the clock | calendar of the month |
| click on the drive icon | drive or USB stick plugged in: open, unmount, eject (no icon otherwise) |

## wiremix (sound)

| Keys | Action |
|---|---|
| Tab / Shift+Tab | next / previous tab |
| ↑ ↓ (or k j) | pick a line |
| → / ← (or l / h) | volume + / − |
| 1 … 9 / 0 / \` | volume 10 … 90 % / 100 % / 0 % |
| m | mute / unmute |
| d | set as default output or input |
| Enter (or c) | open the choice list / confirm |
| Escape | close the list |
| ? | help |
| q | quit |

## wlctl (Wi-Fi)

> ⚠️ WARNING: d DELETES the selected saved network (password included).

| Keys | Action |
|---|---|
| Tab / Shift+Tab | next / previous panel |
| ↑ ↓ (or k j) | move |
| s | scan for networks |
| Space or Enter | connect / disconnect |
| t | auto-connect on / off (saved network) |
| d | FORGET the saved network (deletion) |
| p | share the network (QR code) |
| h | connect to a hidden network |
| / | filter networks by name |
| a | show all |
| Shift+S | speed test (needs speedtest-cli) |
| o / i | turn Wi-Fi on-off / adapter info |
| ? | diagnostics (adapter panel) |
| Escape | close the dialog |
| q or Ctrl+C | quit |

## bluetui (Bluetooth)

> ⚠️ Connect and quit keys: not documented, see the bottom of the bluetui screen.

| Keys | Action |
|---|---|
| s | scan for devices |
| p | pairing on / off (adapter) |
| o | turn Bluetooth on / off |
| d | make the computer discoverable on / off |
| u | unpair the device |
| t | trust the device on / off |
| f | favorite device on / off |
| e | rename the device |

## Discord

> ⚠️ Not checked: Discord's help site refuses automated access. Official list in
> ⚠️ Discord → User Settings → Keybinds (to copy here by hand).

## Claude Code

| Keys | Action |
|---|---|
| Escape | interrupt Claude / close a dialog |
| Escape Escape | clear the input, or (empty input) go back in the conversation |
| Shift+Tab | change permission mode (normal, accept edits, plan, auto…) |
| Ctrl+O | show action details (transcript) |
| Ctrl+T | show / hide the task list |
| Ctrl+B | send a long command to the background |
| Ctrl+R | search the message history |
| Ctrl+G | write the message in the text editor |
| Ctrl+J or \\ then Enter | new line in the message |
| Ctrl+V | paste an image |
| Ctrl+S | stash the message (again to get it back) |
| Ctrl+L | redraw the screen |
| Ctrl+C | interrupt; twice on an empty input = quit |
| Alt+P / Alt+T / Alt+O | change model / extended thinking / fast mode |
| ! command | run a shell command, its output is added to the conversation |
| @file | mention a file |
| ? (empty input) | shortcuts help |
| /btw question | side question, not added to the conversation |
| /clear | new empty conversation |
| /compact | summarize the conversation to free up space |
| /resume | resume a previous conversation |
| /rewind | go back to an earlier point (conversation and/or code) |
| /model | change model |
| /context | show context usage |
| /usage | costs and usage limits |
| /memory | edit CLAUDE.md and memory |
| /permissions | tool permission rules |
| /config | settings |
| /help / /exit | help / quit |
| claude --continue | (in the terminal) resume the last conversation |

## Startup and sleep

| Keys | Action |
|---|---|
| startup | tuigreet login screen: username (remembered), password, then Hyprland |
| Ctrl+Alt+F2 | rescue console (if the login screen does not work) |
| 10 min idle | screensaver: Momoi in fullscreen, closed at the slightest movement (keyboard, touchpad) |
| 15 min idle | screen lock |
| 30 min idle | screen off |
| 1 h idle | suspend |
| systemctl --user stop hypridle | disable automatic sleep until the next session (movie…) |

## Commands: packages

> ⚠️ Package to keep: add it to packages.txt, « Ajouts personnels » section (otherwise not reinstalled).

| Keys | Action |
|---|---|
| maj | update everything (Arch news, yay -Syu, result, .pacnew, reboot?) |
| ejecter | unmount all external drives and power them off: safe to unplug |
| guide-maj | step-by-step update guide (also Super+F3; --en for English) |
| sudo pacman -Syu | update everything (official repositories) |
| yay | update everything, AUR included |
| sudo pacman -S name / yay -S name | install (official / AUR) |
| sudo pacman -Rns name | uninstall with its unneeded dependencies |
| pacman -Qdtq | list dependencies no longer needed (orphans) |
| astuce \[word\] | a random tip (shown when a terminal opens), e.g. astuce yazi |
| outils --tout | installed software, including background packages and dependencies (hidden by Super+F2) |

## Commands: snapper snapshots

| Keys | Action |
|---|---|
| sudo snapper list | list snapshots (pre/post = before/after each pacman) |
| sudo snapper create -d "before test" | create a manual snapshot |
| sudo snapper status 41..42 | files changed between two snapshots |
| sudo snapper undochange 41..42 | undo those changes (e.g. a failed update: pre..post) |
| sudo snapper delete 41 | delete a snapshot |

## Commands: GitHub (gh)

| Keys | Action |
|---|---|
| gh auth status | connection status (token in the keyring) |
| gh repo view --web | open the repository in Firefox |
| gh browse | open the current folder's repository in Firefox |

## Commands: ~/dotfiles repository

| Keys | Action |
|---|---|
| cd ~/dotfiles && git status | see what changed |
| git add file && git commit -m "…" | record a change |
| git push | send to GitHub (Sac2Riz/zenbook-dotfiles) |
| hyprctl reload && hyprctl configerrors | reload Hyprland and check for errors |

## Commands: Wi-Fi (nmcli)

| Keys | Action |
|---|---|
| nmcli device wifi list | visible Wi-Fi networks |
| nmcli --ask device wifi connect NAME | connect (asks for the password) |
| nmcli connection show | saved profiles |
| nmcli connection up id NAME | re-enable a saved profile |
