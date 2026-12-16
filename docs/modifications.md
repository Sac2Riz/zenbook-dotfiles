# Journal des modifications

🇬🇧 [English](changes.md) · 🇫🇷 Français

Machine : ASUS ZenBook Flip 13 UX362FA (i7-8565U, Intel UHD 620, 8 Go RAM, 1920x1080)
Système : Arch Linux, btrfs + snapper, Hyprland + Quickshell + waybar
Dépôt : https://github.com/Sac2Riz/zenbook-dotfiles (basé sur https://github.com/43PR/dotfiles)

But : pouvoir réinstaller la machine à partir de ce dépôt en gardant ce qui sert
encore. Chaque entrée indique son statut : **actif**, ou **abandonné (date)**.
Les fichiers système modifiés sont copiés dans `system/` en reproduisant leur
chemin réel (`system/etc/fstab` → `/etc/fstab`). Les fichiers de `$HOME` hors
`~/.config` sont dans `home/`.

---

## Installation de base (14/12/2026)

### Paquets du socle (installation de base d'Arch, avant ce dépôt)
- **Quoi** : paquets installés lors de l'installation d'Arch (pacstrap), avant `install.sh` ;
  listés dans le README (étape 1) car `install.sh` ne les installe pas.
- **Paquets** : `base` `linux` `linux-firmware` `intel-ucode` `btrfs-progs` `sudo` `nano`
  `man-db` `networkmanager` `git` `mesa` `vulkan-intel` `intel-media-driver` `sof-firmware`
  `intel-gpu-tools`
- **Statut** : actif.

### fstab : suppression des `subvolid=` et `/boot` en 0077
- **Quoi** : dans `/etc/fstab`, retrait des options `subvolid=` (seul `subvol=` reste) ;
  `/boot` (vfat) monté avec `fmask=0077,dmask=0077`.
- **Pourquoi** : avec `subvolid=`, une restauration de snapshot (qui remplace `@` par un
  autre sous-volume, donc avec un autre ID) ne démarre plus. `fmask/dmask=0077` évite
  que `/boot` (dont la graine aléatoire de systemd-boot) soit lisible par tous.
- **Fichiers dépôt** : `system/etc/fstab` (référence : les UUID sont propres à ce disque,
  ne pas copier tel quel sur un autre disque).
- **Hors dépôt** : `/etc/fstab`.
- **Paquets** : aucun.
- **Statut** : actif.

### zram (swap compressé en RAM)
- **Quoi** : `/etc/systemd/zram-generator.conf` : `zram-size = ram / 2`, `zstd`.
- **Pourquoi** : 8 Go de RAM, pas de partition de swap ; zram évite les blocages
  mémoire sans user le SSD.
- **Fichiers dépôt** : `system/etc/systemd/zram-generator.conf`.
- **Hors dépôt** : `/etc/systemd/zram-generator.conf` (le service `systemd-zram-setup@zram0`
  est créé automatiquement au démarrage).
- **Paquets** : `zram-generator`.
- **Statut** : actif.

### snapper + snap-pac
- **Quoi** : configuration snapper `root` pour `/`, sous-volume `@snapshots` monté sur
  `/.snapshots`, timers `snapper-timeline.timer` et `snapper-cleanup.timer` activés,
  snap-pac crée un snapshot avant/après chaque transaction pacman.
- **Pourquoi** : pouvoir revenir en arrière après une mise à jour ou une erreur de config.
- **Fichiers dépôt** : `system/etc/snapper/configs/root` (config par défaut de
  `snapper create-config`, timeline horaire, nettoyage automatique).
- **Hors dépôt** : `/etc/snapper/configs/root`, `/etc/conf.d/snapper`, ligne `/.snapshots`
  de `/etc/fstab`, timers systemd ci-dessus.
- **Paquets** : `snapper`, `snap-pac`.
- **Statut** : actif.

### yay-bin installé à la main
- **Quoi** : `yay-bin` compilé avec `makepkg -si` avant de lancer `./install.sh`.
- **Pourquoi** : l'installation automatique de yay par `install.sh` avait échoué, et le
  script saute alors tous les paquets AUR.
- **Fichiers dépôt** : aucun.
- **Paquets** : `yay-bin` (AUR), dépendances de compilation `base-devel git`.
- **Statut** : actif.

### Avertissement Flathub d'install.sh ignoré
- **Quoi** : `install.sh` a affiché un avertissement sur le dépôt Flathub, ignoré.
- **Constat au 14/12/2026** : le dépôt `flathub` est pourtant bien configuré (niveau
  système, `flatpak remotes`), aucune application Flatpak installée. Rien à refaire.
- **Statut** : sans objet ; flatpak abandonné (15/12/2026), voir « Tri des paquets ».

### Clavier français dans Hyprland
- **Quoi** : `kb_layout = "fr"` dans le bloc `input` de `hyprland.lua`.
- **Pourquoi** : clavier AZERTY (le dépôt amont est en `us`).
- **Fichiers dépôt** : `.config/hypr/hyprland.lua`.
- **Statut** : actif.

### Dossier `~/.local/share/zsh`
- **Quoi** : création de `~/.local/share/zsh`.
- **Pourquoi** : `.zshrc` y range l'historique des dossiers ; sans lui, erreur
  `chpwd_recent_filehandler` à chaque `cd`.
- **Hors dépôt** : `~/.local/share/zsh/`.
- **Statut** : actif.

### `~/.zprofile` : Hyprland au démarrage sur le TTY1
- **Quoi** : `~/.zprofile` lance `exec start-hyprland` si on est sur le TTY1 hors Wayland
  (pas de gestionnaire de connexion).
- **Fichiers dépôt** : `home/.zprofile` ; `~/.zprofile` est un lien symbolique vers lui
  (`install.sh` ne gère que `.config/` et `.zshrc`, d'où le lien manuel).
- **Statut** : remplacé par greetd (15/12/2026) ; gardé comme secours si greetd est
  désactivé (connexion console sur tty1).

### Firefox
- **Quoi** : installation de Firefox.
- **Pourquoi** : nécessaire pour la connexion de Claude Code (le navigateur par défaut
  du dépôt, Brave, n'est pas installé).
- **Paquets** : `firefox`.
- **Statut** : actif.

---

## Personnalisations

### Raccourcis compatibles AZERTY (14/12/2026)
- **Quoi** : les raccourcis des espaces de travail (Super+1…0, Super+Maj+1…0) utilisent
  les codes de touches `code:10` à `code:19` ; le menu d'alimentation passe de `GRAVE`
  à `twosuperior` (touche ²) et le thème clair/sombre de `period` à `colon` (touche :).
  La page Réglages > Raccourcis de Quickshell affiche ces valeurs par défaut et sait
  enregistrer les touches ² et :.
- **Pourquoi** : Hyprland compare le symbole produit par la touche *sans* modificateur.
  En AZERTY, la rangée du haut donne & é " ' ( … et non 1 2 3, la touche ` n'existe pas,
  et le point demande Maj : ces raccourcis ne se déclenchaient jamais.
- **Fichiers dépôt** : `.config/hypr/keybinds.lua`,
  `.config/quickshell/modules/settings/pages/KeybindsPage.qml`.
- **Statut** : actif.

### Verr. Maj donne les chiffres (14/12/2026)
- **Quoi** : `kb_options = "caps:digits_row"` dans le bloc `input` de `hyprland.lua`.
- **Pourquoi** : comportement de Windows : avec Verr. Maj, la rangée du haut donne
  1 2 3… sans tenir Maj, en plus des majuscules. Les autres touches (ù , ; : ! etc.)
  ne changent pas. Préféré à `caps:shiftlock`, qui verrouille Maj sur *toutes* les
  touches (ù → %, ! → §, ; → .…).
- **Fichiers dépôt** : `.config/hypr/hyprland.lua`.
- **Statut** : actif.

### Rétroéclairage du clavier : diagnostic, aucune modification (14/12/2026)
- **Symptôme** : rétroéclairage du clavier éteint, semblait ne pas fonctionner.
- **Diagnostic** :
  - `brightnessctl --list` : périphérique `asus::kbd_backlight` présent (niveaux 0 à 3),
    piloté par `asus-nb-wmi` ; il était à 0.
  - `brightnessctl -d asus::kbd_backlight set 2` fonctionne sans root (accès via
    systemd-logind) : aucun groupe ni règle udev nécessaire.
  - Test wev + relevé des niveaux : **Fn+F7** fait tourner 0 → 1 → 2 → 3 → 0. La touche
    est gérée par le noyau (`asus-nb-wmi`) et n'envoie aucun `XF86KbdBrightnessUp/Down`
    à Hyprland : un raccourci dans keybinds.lua serait inutile.
  - Fn+F2/F3 (volume) et Fn+F4/F5 (luminosité écran) fonctionnent via les raccourcis
    existants de keybinds.lua.
- **Cause** : le niveau était à 0 et `systemd-backlight@leds:asus::kbd_backlight`
  restaure au démarrage le niveau de l'extinction précédente ; il suffit d'appuyer
  sur Fn+F7.
- **Fichiers dépôt / paquets / hors dépôt** : aucun (`wev` installé pour le diagnostic,
  non ajouté à packages.txt ; désinstallé le 15/12/2026).
- **Statut** : sans objet (fonctionne d'origine).

### hypridle : verrouillage, extinction de l'écran, mise en veille (14/12/2026)
- **Quoi** : hypridle verrouille l'écran après 15 min d'inactivité, éteint l'écran
  après 30 min (rallumé à la reprise d'activité) et met en veille après 1 h. L'écran est
  aussi verrouillé avant chaque mise en veille (`before_sleep_cmd`), et
  `inhibit_sleep = 3` fait attendre la veille jusqu'à ce que le verrouillage soit effectif.
- **Verrouillage** : écran de verrouillage Quickshell (`qs ipc call lock lock`, le même que
  Super+Tab, protocole ext-session-lock), et non hyprlock, retiré par le dépôt amont.
- **Lancement** : service systemd utilisateur fourni par le paquet
  (`hypridle.service`, lié à `graphical-session.target`) : démarre et s'arrête avec la
  session Hyprland, redémarré en cas d'erreur. Ajouté à `USER_SERVICES` dans `install.sh`.
- **Particularités** : avec la config Lua, `hyprctl dispatch` attend du Lua :
  `hyprctl dispatch 'hl.dsp.dpms({action = "off"})'` (l'ancienne syntaxe `dpms off`
  échoue). Tout contact sur le pavé tactile compte comme une activité et remet les
  compteurs à zéro.
- **Test** : délais de 20/40/60 s (copie temporaire de la config) : verrouillage,
  extinction, mise en veille et réveil validés le 14/12/2026.
- **Fichiers dépôt** : `.config/hypr/hypridle.conf`, `install.sh`, `packages.txt`.
- **Hors dépôt** : lien `~/.config/systemd/user/graphical-session.target.wants/hypridle.service`
  (créé par `systemctl --user enable`).
- **Paquets** : `hypridle`.
- **Statut** : actif.

### Incident : profil Wi-Fi de la box supprimé pendant un test (14/12/2026)
- **Quoi** : le profil NetworkManager du Wi-Fi de la box (`SSID de la box`) a été supprimé
  à 19:02:22 ; seul `lo` restait dans `nmcli connection show`. Profil recréé à la main
  par le propriétaire (le mot de passe n'est noté nulle part dans ce dépôt).
- **Cause** : lancement automatique de `wlctl` par Claude Code dans un pseudo-terminal
  (`script -qec "timeout 3 wlctl"`) pour vérifier qu'il démarrait.
  `journalctl -u NetworkManager` : `audit: op="connection-delete" name="SSID de la box"
  pid=148391 uid=1000 result="success"`, 0,15 s après le démarrage de wlctl, dont la
  sortie affichait « … is removed ». Le déclencheur exact n'est pas connu (probablement
  des octets reçus sur l'entrée du terminal et interprétés comme la touche « oublier
  ce réseau ») ; il n'a pas été reproduit volontairement.
- **Règle adoptée** : ne jamais lancer d'outil réseau interactif (wlctl, nmtui, bluetui…)
  en test automatique ; vérifier seulement `--version` / `--help`. Ajoutée à CLAUDE.md.
- **Fichiers / paquets / hors dépôt** : aucun changement de configuration réseau.
- **Statut** : résolu (profil recréé, connexion rétablie).

### Applications : yazi, bluetui, wlctl, wiremix, VS Code, Discord (14/12/2026)
- **Quoi** :
  - `yazi` + `poppler fd ripgrep fzf zoxide 7zip` (aperçus et recherche) ;
  - `bluetui` (Bluetooth), `wlctl-bin` (Wi-Fi via NetworkManager, fork d'impala ;
    ni impala ni iwd installés, configuration réseau inchangée), `wiremix` (audio PipeWire) ;
  - `visual-studio-code-bin` (version Microsoft, pour la compatibilité des extensions) ;
  - `discord`.
- **Wayland** : VS Code et Discord tournent en Wayland natif (`xwayland = False` dans
  `hyprctl clients`). Pour VS Code, `~/.config/code-flags.conf` (lu par `/usr/bin/code`)
  rend le choix explicite : `--ozone-platform-hint=auto` et `--enable-wayland-ime`.
- **Lanceur** : yazi, wiremix, VS Code et Discord ont leur propre entrée `.desktop`.
  Entrées ajoutées pour bluetui et wlctl (`Terminal=true` : le lanceur Quickshell les
  ouvre dans kitty).
- **Vérifications** : `--version` pour les outils en terminal ; yazi lancé 3 s sans erreur.
  Voir l'incident Wi-Fi ci-dessus : les outils réseau ne sont plus lancés en test automatique.
- **Fichiers dépôt** : `.config/code-flags.conf` (lié par install.sh),
  `home/.local/share/applications/bluetui.desktop`,
  `home/.local/share/applications/wlctl.desktop`, `packages.txt`.
- **Hors dépôt** : liens `~/.local/share/applications/{bluetui,wlctl}.desktop` vers le dépôt.
- **Paquets** : `yazi poppler fd ripgrep fzf zoxide 7zip bluetui wiremix discord`
  (officiels), `wlctl-bin visual-studio-code-bin` (AUR).
- **Statut** : actif.

### kitty en Wayland natif (14/12/2026)
- **Quoi** : `linux_display_server auto` (au lieu de `x11`) dans `kitty.conf`.
- **Pourquoi** : kitty tournait sous XWayland (`hyprctl clients` : `xwayland = True`).
  Cause : le dépôt amont (commit a3d1a92) force `x11` pour contourner un échec d'EGL sur
  les vieux GPU Intel Ivy Bridge (HD 4000). L'UHD 620 gère EGL : test en Wayland sans
  erreur, nouvelles fenêtres `xwayland = False`. Aucune variable d'environnement de
  `hyprland.lua` ne forçait X11.
- **À surveiller** : une mise à jour du dépôt amont (`update.sh`) peut remettre `x11`.
- **Fichiers dépôt** : `.config/kitty/kitty.conf`.
- **Statut** : actif.

### Firefox comme navigateur, Brave retiré de la config (14/12/2026)
- **Quoi** : `browser = "firefox"` dans `hyprland.lua` ; règle de fenêtre Brave (en
  commentaire) adaptée à Firefox dans `rules.lua` ; Firefox défini comme navigateur par
  défaut XDG (`xdg-settings` + `xdg-mime` pour http, https, text/html, xhtml).
- **Pourquoi** : le dépôt amont utilise Brave, non installé et non voulu. Super+B
  (`default-browser.py`) et `$BROWSER` (terminal, VS Code) lisent le navigateur XDG par
  défaut : il est maintenant fixé explicitement, au lieu de dépendre du fait que Firefox
  soit le seul navigateur installé.
- **Non modifié** : les listes de navigateurs pris en charge de Quickshell
  (`KeybindsPage.qml` : choix dans Réglages, affiché seulement si installé ;
  `Bar.qml`, `MediaOsd.qml` : détection des lecteurs multimédias). Firefox y figure déjà.
- **Fichiers dépôt** : `.config/hypr/hyprland.lua`, `.config/hypr/rules.lua`.
- **Hors dépôt** : `~/.config/mimeapps.list` (fichier réécrit par les applications, donc
  non lié au dépôt : à refaire avec les commandes de la section Réinstallation).
- **Statut** : actif.

### Droits d'exécution des scripts, réordonnancement de xed (14/12/2026)
- **Quoi** : bit exécutable (755) commité pour `update-dot-cursor.py`,
  `spotify-queue.py`, `spotify_cdp.py` ; changement de `xed/accels` annulé.
- **Pourquoi** : `install.sh` (et `update.sh`) fait `chmod +x` sur tous les `.sh`/`.py`
  de `.config`, ce qui laissait ces trois fichiers « modifiés » dans git. Une fois les
  droits commités, la différence ne revient plus. `core.fileMode` est laissé à `true`
  pour continuer à voir les vrais changements de droits. `xed/accels` : simple
  déplacement d'une ligne commentée par xed, sans effet (s'il revient à chaque
  utilisation de xed, envisager d'ignorer ce fichier).
- **Fichiers dépôt** : les trois scripts ci-dessus (droits seulement).
- **Statut** : actif.

### github-cli et publication du dépôt (14/12/2026)
- **Quoi** : installation de `github-cli`, connexion avec `gh auth login` (GitHub.com,
  HTTPS, identifiants git gérés par gh, connexion par le navigateur), puis
  `git push origin main` vers le fork public `Sac2Riz/43PR`.
- **Avant publication** : le nom du réseau Wi-Fi (cité dans l'entrée de l'incident) a été
  remplacé par « SSID de la box » et les commits locaux non poussés ont été réécrits
  (`git filter-branch`), pour qu'il n'apparaisse pas dans l'historique public. Règle
  ajoutée à CLAUDE.md.
- **Hors dépôt** : `~/.config/gh/` (jeton d'accès : ne jamais l'ajouter au dépôt).
- **Paquets** : `github-cli`.
- **Statut** : actif.

### Jeton GitHub dans le trousseau chiffré (gnome-keyring) (14/12/2026)
- **Quoi** :
  - `.config/gh/` ajouté au `.gitignore` (vérifié avec `git check-ignore`) ;
  - gnome-keyring installé, démarré par le socket systemd utilisateur
    `gnome-keyring-daemon.socket` (activé par le paquet, ajouté à `USER_SERVICES` dans
    `install.sh`) ;
  - `/etc/pam.d/login` : `pam_gnome_keyring.so` (lignes `optional`) pour créer et
    déverrouiller le trousseau « login » avec le mot de passe de session sur le TTY1 ;
  - `gh auth logout` puis `gh auth login` pour ranger le jeton dans le trousseau.
- **Pourquoi** : `gh auth login` avait écrit le jeton en clair dans
  `~/.config/gh/hosts.yml` (droits 600, jamais suivi par git : aucun `gho_` dans
  l'historique). Avec un service Secret Service disponible, gh le range chiffré.
- **Fichiers dépôt** : `.gitignore`, `install.sh`, `packages.txt`,
  `system/etc/pam.d/login`.
- **Hors dépôt** : `/etc/pam.d/login` (sauvegarde de l'original :
  `/etc/pam.d/login.avant-keyring`), trousseau `~/.local/share/keyrings/`.
- **Paquets** : `gnome-keyring`, `libsecret`.
- **Vérification** : après redémarrage, `gkr-pam: unlocked login keyring` dans le journal ;
  `gh auth status` affiche `(keyring)` et `hosts.yml` ne contient plus `oauth_token`.
- **Statut** : actif.

### Aide-mémoire (14/12/2026)
- **Quoi** : `AIDE-MEMOIRE.md` à la racine du dépôt : raccourcis Hyprland (relevés avec
  `hyprctl binds`), touches Fn, hypridle, outils en terminal, paquets, snapper, git, gh.
- **Pourquoi** : retrouver rapidement les raccourcis et commandes de cette installation.
- **Fichiers dépôt** : `AIDE-MEMOIRE.md` (à mettre à jour quand un raccourci change).
- **Statut** : remplacé (15/12/2026) par raccourcis.md / keybinds.md, générés automatiquement ;
  `AIDE-MEMOIRE.md` supprimé.

### Commandes `raccourcis` et `outils` (Super+F1 / Super+F2) (14/12/2026)
- **Quoi** : deux commandes avec recherche en direct (fzf, correspondance exacte), ouvertes
  aussi par Super+F1 / Super+F2 dans une fenêtre kitty flottante centrée (1100×650).
  - `raccourcis` : les raccourcis Hyprland sont lus **automatiquement** : 
    `aide/extraire-raccourcis.lua` exécute la vraie config (hyprland.lua → keybinds.lua,
    états Quickshell) avec un faux objet `hl` qui note chaque `bind`. Touches affichées en
    AZERTY (code:10 → &, twosuperior → ², XF86… → Fn+F…). Description : commentaire
    `-- aide: …` sur la ligne du bind (ajouté pour Super+Espace et la loupe), sinon devinée
    d'après l'action. Le reste (ZenBook, kitty, yazi, Firefox, VS Code, wiremix, wlctl,
    bluetui, Discord, Claude Code, commandes snapper / gh / git / nmcli) est dans
    `aide/raccourcis.txt`, maintenu à la main ; chaque raccourci y a été vérifié dans la
    config réelle (table de kitty, omni.ja de Firefox) ou la doc officielle (PDF VS Code,
    docs Claude Code, README yazi / wlctl / wiremix / bluetui). Discord : non vérifiable
    (site d'aide inaccessible aux outils), section à compléter à la main.
  - `outils` : liste calculée à chaque lancement (`pacman -Qqe`, AUR via `pacman -Qqm`),
    descriptions françaises dans `aide/outils.txt` (sinon description pacman « à traduire »),
    origine : partie 43PR ou « Ajouts personnels » de packages.txt, ou ligne « **Paquets** » /
    commande pacman de ce journal ; sinon « ⚠ NON SUIVI ».
- **Constat au 14/12/2026** : 15 paquets non suivis : socle de l'installation Arch (base,
  linux, linux-firmware, intel-ucode, mesa, vulkan-intel, intel-media-driver, sof-firmware,
  sudo, nano, man-db, btrfs-progs), intel-gpu-tools, wev, yay-bin-debug.
- **Détails** : les couleurs suivent le thème (palette 16 couleurs du terminal, `fzf
  --color=16`). La fenêtre utilise `remember_window_size=no`, sinon kitty impose la taille
  de sa dernière fenêtre et ignore la règle `size`. Hyprland : motif de classe en
  expression régulière (`^(aide-memoire)$`), pas en motif Lua.
- **Fichiers dépôt** : `bin/raccourcis`, `bin/outils`, `aide/aide_commun.py`,
  `aide/extraire-raccourcis.lua`, `aide/raccourcis.txt`, `aide/outils.txt`,
  `.config/hypr/keybinds.lua`, `.config/hypr/rules.lua`, `AIDE-MEMOIRE.md`, `packages.txt`.
- **Hors dépôt** : liens `~/.local/bin/raccourcis` et `~/.local/bin/outils` (le PATH de
  zsh contient déjà `~/.local/bin`, ligne 93 du .zshrc).
- **Paquets** : `lua` (déjà présent comme dépendance, rendu explicite), `fzf` (déjà suivi).
- **Statut** : actif.

### Tri des paquets : 16 paquets désinstallés (15/12/2026)
- **Quoi** : désinstallation (`pacman -Rns`, 70 paquets avec les dépendances, ~226 Mio)
  des applications graphiques remplacées par des équivalents terminal ; snapshot snapper
  « Avant tri des paquets » pris juste avant.
- **Abandonnés (15/12/2026)** :
  - `mpvpaper` abandonné (15/12/2026) : fonds d'écran vidéo. Le sélecteur de fonds
    (non modifié) sait encore en lancer : choisir une vidéo n'aura plus d'effet.
    `live-wallpaper-pause.sh` n'est plus lancé au démarrage (le script reste).
  - `gpu-screen-recorder` abandonné (15/12/2026) : Super+R (enregistrement vidéo)
    désactivé, gardé en commentaire dans keybinds.lua.
  - `tesseract`, `tesseract-data-eng` abandonnés (15/12/2026) : Maj+F12 (OCR) désactivé,
    gardé en commentaire.
  - `network-manager-applet` abandonné (15/12/2026) : `nm-applet` retiré du démarrage ;
    Wi-Fi par wlctl.
  - `blueman` abandonné (15/12/2026) : Bluetooth par bluetui.
  - `pavucontrol` abandonné (15/12/2026) : son par wiremix.
  - `thunar`, `thunar-volman`, `thunar-archive-plugin`, `tumbler` abandonnés (15/12/2026) :
    Super+E ouvre yazi dans kitty (`fileManager = "kitty -e yazi"`) ; yazi devient
    l'application par défaut des dossiers ; `udiskie` remplace thunar-volman.
  - `xed` abandonné (15/12/2026) : éditeur de texte par VS Code ou dans le terminal.
  - `nwg-look` abandonné (15/12/2026) : thème GTK déjà géré par le script de thème 43PR.
  - `nvtop` abandonné (15/12/2026) : pas de carte graphique dédiée (btop suffit).
  - `flatpak` abandonné (15/12/2026) : aucune application Flatpak ; les pages Mises à jour
    et Stockage de Quickshell vérifient sa présence et l'ignorent.
  - `wev` abandonné (15/12/2026) : installé seulement pour un diagnostic.
  - `hyprlock` : déjà absent (retiré par le dépôt amont), rien à faire.
- **Fichiers dépôt** : `.config/hypr/hyprland.lua` (fileManager, démarrage : nm-applet et
  live-wallpaper-pause retirés, udiskie ajouté), `.config/hypr/keybinds.lua` (Super+R et
  Maj+F12 en commentaire), `.config/hypr/rules.lua` (règles pavucontrol, blueman,
  nm-connection-editor retirées), `bin/raccourcis` (yazi lancé par `kitty -e` reconnu),
  `packages.txt`, `aide/outils.txt`, `AIDE-MEMOIRE.md`.
- **Hors dépôt** : `~/.config/mimeapps.list` : `inode/directory=yazi.desktop`
  (`xdg-mime default yazi.desktop inode/directory`).
- **Paquets** : `udiskie` (montage automatique des clés USB, lancé par Hyprland, sans icône).
- **Laissés en place** : configs `.config/xed` et `.config/nwg-look` du dépôt amont
  (sans effet, recréées par update.sh) ; réglage OCR de Quickshell (sans effet).
- **Statut** : actif.

### Fenêtres flottantes : déplacer / redimensionner au pavé tactile (15/12/2026)
- **Constat** : les raccourcis existaient et étaient actifs (Super+Espace bascule en
  flottant, Super+clic gauche déplace, Super+clic droit redimensionne), mais au pavé
  tactile il faut garder Super, enfoncer le pavé et glisser en même temps.
- **Quoi** : deux raccourcis « souris » sur des touches du clavier (possibilité prévue par
  Hyprland pour les pavés tactiles) : Super+Ctrl maintenus + glisser un doigt = déplacer,
  Super+Alt maintenus + glisser un doigt = redimensionner.
- **Fichiers dépôt** : `.config/hypr/keybinds.lua`, `bin/raccourcis` (noms des touches),
  `AIDE-MEMOIRE.md`.
- **Paquets / hors dépôt** : aucun.
- **Statut** : actif (testé au pavé tactile par le propriétaire le 15/12/2026).

### Écran de verrouillage : fond d'écran flouté au lieu des fenêtres (15/12/2026)
- **Constat** : Lock.qml affiche déjà par défaut le fond d'écran flouté (réglages par
  défaut : « Use wallpaper », flou 85 %), mais il lit le fond actuel dans
  `~/.cache/43pr/last-wallpaper`, écrit seulement par le sélecteur de fonds. Le fond ayant
  été posé par l'installateur (script de thème, `~/.local/state/43pr/state.json`), ce
  fichier n'existait pas : repli sur une capture d'écran, donc fenêtres visibles.
- **Quoi** : `wallpaper-restore.sh` (lancé à chaque démarrage de Hyprland) écrit ce fichier
  à partir de `state.json`. Lock.qml, le sélecteur et leurs réglages ne sont pas modifiés.
  Vérifié avec l'aperçu (`qs ipc call lock preview`) : fond flouté, aucune fenêtre.
- **Fichiers dépôt** : `.config/hypr/scripts/wallpaper-restore.sh`.
- **Hors dépôt** : `~/.cache/43pr/last-wallpaper` (recréé automatiquement).
- **Paquets** : aucun.
- **Statut** : actif.

### Barre : waybar remplace la barre Quickshell (15/12/2026)
- **Quoi** : barre waybar d'après https://github.com/cooxeo/waybar-config (commit db4209c,
  3 fichiers : config, style, palette grise), en haut. Quickshell reste lancé pour tout le
  reste (verrouillage, menus, sélecteur de fonds, réglages, notifications, sons) ; seule sa
  barre est masquée (`services/BarBus.qml` : `visible: false`).
- **Adaptations de la config d'origine** :
  - clics Bluetooth / Wi-Fi / son : bluetui / wlctl / wiremix dans un kitty flottant centré
    900×600 (`tui.sh`, classe `waybar-<appli>`, règle `waybar-tui` de rules.lua), un second
    clic referme ; clic droit sur le son : couper (l'original : blueman-manager,
    nm-connection-editor, couper au clic gauche) ;
  - marche/arrêt : menu d'alimentation Quickshell (`qs ipc call powermenu toggle`) ;
    l'original faisait `hyprctl dispatch exit` (fermeture de session sans confirmation,
    de plus invalide avec la config Lua de Hyprland 0.57) ;
  - nouvelle icône de notifications (`notifications.sh`) : nombre = taille de l'historique
    `~/.cache/43pr/notifications.json`, même calcul que la barre Quickshell (pas de notion de
    « non lu » dans Quickshell) ; état « ne pas déranger » via `qs ipc call notifications
    isDnd`. Clic : panneau Quickshell ancré au bord droit (`qs ipc call sidepanel toggleAt
    <écran> right 40 0`, sinon il s'ouvre à gauche, ancienne place de la barre) ; clic
    droit : ne pas déranger. Le panneau lui-même n'est pas modifié ;
  - horloge en français (`locale` + format `{:L…}`), clic sur l'horloge (swaync) retiré,
    police du calendrier corrigée (« Awaita Mono » n'existe pas) ;
  - icône Wi-Fi selon le signal, couleurs d'alerte de la batterie (30 % / 20 %).
- **Couleurs** : modèle `.config/43pr/templates/waybar-colors.css` ajouté aux cibles du script
  de thème (`targets.toml`, cible `[waybar]`) → `~/.config/waybar/colors.css` (généré, ignoré
  par git), waybar rechargé par SIGUSR2 à chaque changement de fond d'écran. Matugen et les
  autres cibles inchangés.
- **Raccourci** : Super+Maj+W affiche / masque waybar (`pkill -SIGUSR1 -x waybar`) au lieu de
  la barre Quickshell.
- **Piège rencontré** : les icônes Font Awesome (caractères spéciaux) se perdent si on recopie
  la config à la main : config régénérée par script depuis le fichier original.
- **Fichiers dépôt** : `.config/waybar/{config.jsonc,style.css,notifications.sh,tui.sh}`,
  `.config/43pr/templates/waybar-colors.css`, `.config/43pr/targets.toml`,
  `.config/quickshell/services/BarBus.qml`, `.config/hypr/hyprland.lua` (démarrage de waybar),
  `.config/hypr/keybinds.lua`, `.config/hypr/rules.lua`, `.gitignore`, `packages.txt`,
  `aide/outils.txt`, `aide/raccourcis.txt`, `AIDE-MEMOIRE.md`.
- **Hors dépôt** : liens `~/.config/waybar/*` et `~/.config/43pr/templates/waybar-colors.css`
  (créés par install.sh comme les autres fichiers de .config), `~/.config/waybar/colors.css`
  (généré par `theme.py apply`).
- **Paquets** : `waybar` (+ 13 dépendances), `jq` (déjà présent, rendu suivi).
- **Statut** : actif.

### Démarrage : écran de connexion greetd + tuigreet (15/12/2026)
- **Constat** : `~/.zprofile` fonctionnait (Hyprland avait pour parent direct `login`) ;
  l'« invite de commande » au démarrage était la connexion console de tty1
  (`zenbook login:`), après laquelle Hyprland démarrait seul.
- **Choix** : greetd + tuigreet (écran de connexion texte), plutôt que connexion automatique
  puis verrouillage Quickshell. Sécurité identique à avant : pas de session ouverte sans mot
  de passe ; le trousseau est déverrouillé par le mot de passe de connexion.
- **Quoi** : greetd sur tty1 (remplace getty@tty1, `Conflicts=` du service) lance
  `tuigreet --time --remember --asterisks --greeting '…' --cmd start-hyprland` sous
  l'utilisateur `greeter` ; après le mot de passe, `start-hyprland`. PAM de greetd complété
  par `pam_gnome_keyring.so` (auth + session auto_start), comme `/etc/pam.d/login`.
- **Vérifié après redémarrage** : chaîne greetd → start-hyprland → Hyprland ; waybar,
  Quickshell (barre masquée), udiskie, hypridle lancés ; nm-applet absent ; trousseau
  `login` déverrouillé, `gh auth status` : (keyring). Message sans effet dans le journal :
  « gkr-pam: couldn't unlock the login keyring » pour l'utilisateur `greeter` (aucun
  processus ne reste sous cet utilisateur).
- **Secours** : Ctrl+Alt+F2 = console ; `sudo systemctl disable greetd` puis redémarrer pour
  revenir à la connexion console (le `.zprofile` relance Hyprland).
- **Fichiers dépôt** : `system/etc/greetd/config.toml`, `system/etc/pam.d/greetd`,
  `packages.txt`, `aide/outils.txt`, `AIDE-MEMOIRE.md`.
- **Hors dépôt** : `/etc/greetd/config.toml`, `/etc/pam.d/greetd` (copies dans `system/`),
  service `greetd.service` activé.
- **Paquets** : `greetd`, `greetd-tuigreet`.
- **Statut** : actif.

### waybar : batterie stable, panneau de notifications sous la barre (15/12/2026)
- **Batterie** : un clic basculait vers `format-alt` (`{icon}{capacity}%`, sans espace),
  d'où l'impression que l'icône rapetissait. `format-alt` retiré (le clic ne change plus
  rien) ; espace ajouté dans `format-full`.
- **Panneau de notifications** : ouvert au bord droit en mode « vertical », il ignorait la
  barre du haut et la recouvrait. Il est maintenant ouvert en mode « barre en haut »
  (`qs ipc call sidepanel toggleAt <écran> top <largeur − 30> 31`, 31 px = hauteur de
  waybar) : Quickshell le place 4 px sous la barre. Côté droit et hauteur réduite par les
  réglages existants du panneau (Réglages → Side panel : PANEL SIDE = right, HEIGHT = 85 %),
  écrits dans `~/.config/quickshell/state/sidepanel-state.json`. Code du panneau inchangé.
- **Icône « réglage » avec 5 %** : c'est la luminosité de l'écran (module `backlight`,
  icône soleil de Font Awesome), rien à changer.
- **Fichiers dépôt** : `.config/waybar/config.jsonc`, `.config/waybar/notifications.sh`.
- **Hors dépôt** : `~/.config/quickshell/state/sidepanel-state.json` (dossier state/ ignoré
  par git ; modifiable par l'interface de réglages).
- **Paquets** : aucun.
- **Statut** : actif.

### Orphelins de l'installation AUR retirés (15/12/2026)
- **Constat** : après le tri des paquets, `pacman -Qdtq` listait encore `meson` (outil de
  compilation installé le 14/12 pour construire mpvpaper) et `mpvpaper-debug` ;
  `yay-bin-debug` (symboles de débogage de yay, installé explicitement) ne servait à rien.
- **Quoi** : `pacman -Rns meson mpvpaper-debug yay-bin-debug`, qui a aussi retiré `ninja` et
  `python-tqdm`. Plus aucun orphelin (`pacman -Qdtq` vide).
- **Abandonnés (15/12/2026)** : `meson`, `mpvpaper-debug`, `yay-bin-debug`, `ninja`,
  `python-tqdm` (aucun n'était dans packages.txt).
- **Fichiers dépôt / hors dépôt** : aucun. **Paquets** : aucun ajouté.
- **Statut** : fait.

### Fonds d'écran : dossier `wallpapers/` du dépôt, fond aléatoire au démarrage (15/12/2026)
- **Quoi** :
  - le fond d'origine de 43PR (`wallhaven-k8jvm7.jpg`) est retiré du dépôt ; nouveau dossier
    `wallpapers/` (vide, `.gitkeep`) où ajouter ses propres fonds ;
  - `~/Pictures/Wallpapers` (dossier lu par le sélecteur Super+W, `config.json`) devient un
    lien vers `~/dotfiles/wallpapers` : le sélecteur montre ces fonds, sans être modifié ;
  - au démarrage, `wallpaper-random.sh` (remplace `wallpaper-restore.sh` dans le démarrage
    de hyprland.lua) tire une image au hasard (jpg, jpeg, png, webp ; pas de vidéo ni de
    GIF pour la batterie ; jamais deux fois de suite la même s'il y a le choix) et
    l'applique avec `commands.sh` du sélecteur, transition « fade » : écran de verrouillage
    (`last-wallpaper`) et couleurs matugen (script de thème) suivent ;
  - dossier vide : `wallpaper-restore.sh` remet le dernier fond. En attendant des fonds
    personnels, l'ancien fond est gardé hors dépôt : `~/Pictures/ancien-fond-43PR-wallhaven-k8jvm7.jpg`.
- **Testé** : dossier vide (dernier fond gardé) et dossier avec une image (image posée,
  `state.json` et `last-wallpaper` mis à jour) ; image de test retirée ensuite.
- **Attention** : le dépôt est public, les fonds de `wallpapers/` le sont aussi.
- **Fichiers dépôt** : `.config/hypr/scripts/wallpaper-random.sh`, `.config/hypr/hyprland.lua`,
  `wallpapers/.gitkeep`, `wallhaven-k8jvm7.jpg` (supprimé).
- **Hors dépôt** : lien `~/Pictures/Wallpapers` → `~/dotfiles/wallpapers` ; lien
  `~/.config/hypr/scripts/wallpaper-random.sh` (un nouveau fichier de `.config` doit être
  relié à la main, ou par `install.sh` lors d'une réinstallation).
- **Paquets** : aucun.
- **Statut** : actif.

### Scripts de réinstallation `pre-install.sh` et `post-install.sh` (15/12/2026)
- **Quoi** : les commandes à copier de la section Réinstallation deviennent deux scripts :
  `pre-install.sh` (avant `install.sh` : fstab, snapper + snap-pac, zram) et
  `post-install.sh` (après : liens `.zprofile` / lanceur / `raccourcis` / `outils`, lien des
  fonds d'écran, réglages du panneau Quickshell, couleurs, applis par défaut, hypridle,
  identité git noreply, PAM login + gnome-keyring, greetd + tuigreet). Chaque étape système
  est expliquée et confirmée ; chaque étape vérifie d'abord si elle est déjà faite.
- **Pourquoi l'ordre** : `install.sh` installe tout `packages.txt` (AUR compris, yay
  compilé seul) ; snapper doit être configuré avant, pour que snap-pac trouve la config.
- **Testé** : syntaxe des deux scripts ; `post-install.sh` lancé sur cette machine : rien à
  changer, aucune question (tout déjà en place).
- **Fichiers dépôt** : `pre-install.sh`, `post-install.sh`, `modifications.md` (Réinstallation).
- **Paquets / hors dépôt** : aucun.
- **Statut** : actif.

### Dépôt public zenbook-dotfiles : documentation bilingue générée (15/12/2026)
- **Quoi** :
  - nouveau dépôt public `Sac2Riz/zenbook-dotfiles` (historique complet conservé, 43PR
    crédité) ; vérification de tout l'historique avant publication : aucun jeton, mot de
    passe, nom de Wi-Fi, clé ni adresse e-mail personnelle (auteurs des commits : adresses
    `noreply` ou contributeurs publics de 43PR) ;
  - `README.md` (anglais, page d'accueil GitHub) et `README.fr.md` : présentation,
    installation (socle Arch, `pre-install.sh`, `install.sh`, `post-install.sh`),
    fonds d'écran, modifications, confidentialité, crédits (43PR/dotfiles,
    cooxeo/waybar-config) ; `LICENSE` : MIT de 43PR + ligne pour les modifications ;
  - fichiers générés par `aide/generer-docs.sh`, lancé avant chaque commit par le crochet
    `.githooks/pre-commit` (`core.hooksPath`, activé par `post-install.sh`) :
    `raccourcis.md` / `keybinds.md` (`raccourcis --markdown [--en]`) et `logiciels.md` /
    `packages.md` (`outils --markdown [--en]`) ;
  - anglais : `aide/raccourcis.en.txt` (même structure que raccourcis.txt),
    `aide/hyprland.en.txt` (descriptions Hyprland), `aide/outils.en.txt` (logiciels) ; une
    traduction manquante est signalée par le générateur ;
  - `changes.md` : traduction anglaise de ce journal, tenue à jour avec lui ;
  - `AIDE-MEMOIRE.md` supprimé : son contenu est dans raccourcis.md (sections « Démarrage
    et veille » et « Commandes : paquets » ajoutées à raccourcis.txt) ;
  - retirés : présentation de 43PR (`docs/README.*.md` en 7 langues, `assets/banner.png`,
    `assets/desktop.png`), qui décrivait la config d'origine.
- **Corrections au passage** : description « quitter Hyprland » (retour à l'écran de
  connexion, plus au terminal) ; ligne « clic sur la batterie » (plus d'effet depuis le
  retrait de `format-alt`) ; `gvfs`, `ffmpegthumbnailer`, `slurp` (Thunar et OCR partis) ;
  une ligne `! commande | …` n'est plus prise pour un avertissement.
- **Socle Arch** : entrée « Paquets du socle » ajoutée en tête du journal ; `outils` ne
  signale plus aucun paquet non suivi.
- **Fichiers dépôt** : `README.md`, `README.fr.md`, `changes.md`, `raccourcis.md`,
  `keybinds.md`, `logiciels.md`, `packages.md`, `LICENSE`, `aide/generer-docs.sh`,
  `.githooks/pre-commit`, `aide/*.en.txt`, `aide/aide_commun.py`, `bin/raccourcis`,
  `bin/outils`, `aide/raccourcis.txt`, `aide/outils.txt`, `post-install.sh`, `CLAUDE.md`.
- **Hors dépôt** : `git config core.hooksPath .githooks` (config locale du dépôt) ; dépôt
  distant `origin` → `Sac2Riz/zenbook-dotfiles`, `upstream` → `43PR/dotfiles` (lecture).
- **Paquets** : aucun.
- **Statut** : actif.

### Noms des fichiers Markdown en minuscules, « ajout personnel » (15/12/2026)
- **Quoi** :
  - `MODIFICATIONS.md`, `CHANGES.md`, `RACCOURCIS.md`, `KEYBINDS.md`, `LOGICIELS.md`,
    `PACKAGES.md` renommés en minuscules (`modifications.md`, `changes.md`…) ; tous les
    renvois mis à jour (README, scripts, générateur, crochet, CLAUDE.md, journal). Restent en
    majuscules : `README.md`, `README.fr.md`, `LICENSE` et `CLAUDE.md` (nom exigé par Claude
    Code) ;
  - colonne Origine de logiciels.md / packages.md : l'ancienne étiquette (avec le prénom) devient « ajout
    personnel » / « personal addition » (et « … (journal) »). La section de `packages.txt`
    est renommée ensuite (entrée suivante).
- **Fichiers dépôt** : les six fichiers renommés, `bin/outils`, `aide/generer-docs.sh`,
  `.githooks/pre-commit`, `README.md`, `README.fr.md`, `CLAUDE.md`, `post-install.sh`, et les
  commentaires qui citaient le journal.
- **Paquets / hors dépôt** : aucun.
- **Statut** : actif.

### Documentation dans `docs/`, prénom retiré du dépôt (15/12/2026)
- **Quoi** :
  - `README.fr.md`, `modifications.md`, `changes.md`, `raccourcis.md`, `keybinds.md`,
    `logiciels.md`, `packages.md` déplacés dans `docs/` ; restent à la racine : `README.md`
    (page d'accueil de GitHub), `LICENSE` et `CLAUDE.md` (Claude Code le lit à la racine).
    Liens des README corrigés (`docs/…` depuis la racine, `../` depuis docs/) ; le
    générateur écrit dans `docs/` et `outils` lit `docs/modifications.md` ;
  - section `# Ajouts Kévin` de `packages.txt` renommée `# Ajouts personnels` (et lue sous ce
    nom par `outils`) ; commentaires « ajout Kévin » / « (Kévin) » des configs et scripts
    devenus « ajout personnel » ; dans le journal, « le propriétaire ». Le prénom ne figure
    plus dans les fichiers actuels (il reste dans l'ancien historique git).
- **Vérifié** : `hyprctl reload` sans erreur ; docs régénérées, 22 paquets « ajout
  personnel », aucun non suivi ; liens relatifs des fichiers de docs/ ; syntaxe des scripts.
- **Fichiers dépôt** : `docs/` (fichiers déplacés), `README.md`, `CLAUDE.md`, `packages.txt`,
  `bin/outils`, `bin/raccourcis`, `aide/generer-docs.sh`, `aide/*.txt`, `.githooks/pre-commit`,
  `install.sh`, `pre-install.sh`, `post-install.sh`, `.gitignore`, commentaires de
  `.config/hypr/`, `.config/waybar/`, `.config/43pr/`, `BarBus.qml`,
  `system/etc/greetd/config.toml`.
- **Paquets / hors dépôt** : aucun.
- **Statut** : actif.

### Démarrage : coquille `qiuet` corrigée en `quiet` (15/12/2026)
- **Constat** : `/proc/cmdline` se terminait par `rw qiuet` : option inconnue, ignorée par le
  noyau, donc démarrage pas silencieux. Coquille de l'installation de base, dans l'entrée
  systemd-boot `arch.conf`.
- **Quoi** : `qiuet` → `quiet` dans `/boot/loader/entries/arch.conf` (original gardé en
  `arch.conf.avant-quiet`, ignoré par systemd-boot, qui ne lit que les `.conf`).
- **Vérifié** : la copie de l'entrée contient `quiet` ; effet au prochain redémarrage
  (`cat /proc/cmdline`). Microcode Intel bien chargé par le hook `microcode` de mkinitcpio
  (pas de ligne `initrd /intel-ucode.img` nécessaire).
- **Fichiers dépôt** : `system/boot/loader/entries/arch.conf` (copie de référence).
- **Hors dépôt** : `/boot/loader/entries/arch.conf`.
- **Paquets** : aucun.
- **Statut** : actif.

### README : capture d'écran, lien de traduction réparé (15/12/2026)
- **Quoi** : capture d'écran ajoutée par le propriétaire depuis l'éditeur web de GitHub. Le
  `<img>` collé juste au-dessus du lien de langue, sans ligne vide, faisait lire ce lien
  comme du HTML brut (non cliquable) : titre, puis liens de langue, puis capture, séparés
  par des lignes vides ; texte alternatif « Desktop screenshot ». Retour à la ligne après
  le crédit cooxeo : un simple saut de ligne est ignoré en Markdown, remplacé par une ligne
  vide (nouveau paragraphe). Rendu vérifié avec l'API Markdown de GitHub. Même correction
  pour la capture ajoutée ensuite dans `docs/README.fr.md` (texte alternatif « Capture
  d'écran du bureau »).
- **Fichiers dépôt** : `README.md`, `docs/README.fr.md`.
- **Paquets / hors dépôt** : aucun.
- **Statut** : actif.

### README allégés, sur le modèle de celui de 43PR (15/12/2026)
- **Quoi** : `README.md` et `docs/README.fr.md` réécrits : en-tête centré (titre, phrase,
  badge Hyprland 0.57 seul, navigation Fonctionnalités · Raccourcis · Installation ·
  Documentation, langues), capture, 7 fonctionnalités, tableau de 14 raccourcis essentiels
  (le reste replié dans « Plus de raccourcis », avec le lien vers la liste complète),
  installation en 5 commandes (socle Arch replié), une ligne de liens de documentation,
  crédits. Retirés : « Modifier la config », « Confidentialité », détail du générateur et
  des fonds d'écran (les règles restent dans CLAUDE.md, le détail dans ce journal).
- **À savoir** : les deux tableaux de raccourcis du README sont écrits à la main (la liste
  complète, elle, est générée) : à mettre à jour si un de ces raccourcis change.
- **Vérifié** : rendu par l'API Markdown de GitHub (tableaux, blocs repliables, encadré,
  liens relatifs).
- **Fichiers dépôt** : `README.md`, `docs/README.fr.md`.
- **Paquets / hors dépôt** : aucun.
- **Statut** : actif.

### Raccourcis : flèches, Super+L, Impr écran ; Super+X et Super+Maj+E retirés (15/12/2026)
- **Quoi** :
  - navigation aux flèches au lieu de H/J/K/L : Super+← ↑ → ↓ (changer de fenêtre),
    Super+Maj+flèches (déplacer), Super+Ctrl+flèches (redimensionner) ;
  - verrouillage : Super+L (au lieu de Super+Tab, libéré) ;
  - captures : Impr écran (plein écran) et Maj+Impr écran (zone), au lieu de Suppr et
    Maj+Suppr ;
  - retirés : Super+X (disposition de clavier suivante : une seule disposition, fr) et
    Super+Maj+E (quittait Hyprland sans confirmation, à côté de Super+E) ; se déconnecter
    par le menu d'alimentation Super+².
- **Pourquoi** : Suppr était intercepté par Hyprland : il n'effaçait plus rien dans les
  applications (texte, fichiers dans yazi). Flèches plus naturelles que H/J/K/L (habitude
  de Vim), ce qui libère L pour le verrouillage.
- **Détails** : valeurs par défaut aussi changées dans la page Réglages → Raccourcis de
  Quickshell (verrouillage, captures, ligne « KB LAYOUT » retirée, raccourcis fixes affichés
  en flèches) ; `state/binds.lua` n'existe pas, donc aucune valeur enregistrée ne les
  remplace. Le générateur affiche les flèches ← ↑ → ↓.
- **Vérifié** : `hyprctl reload` sans erreur ; `hyprctl binds` : Print, Maj+Print, Super+L
  et les 12 raccourcis fléchés présents ; Suppr, Super+X, Super+Maj+E, Super+H et Super+Tab
  absents. Touche Impr écran à confirmer par un essai.
- **Fichiers dépôt** : `.config/hypr/keybinds.lua`, `.config/hypr/hypridle.conf`
  (commentaire), `.config/quickshell/modules/settings/pages/KeybindsPage.qml`,
  `bin/raccourcis`, `README.md`, `docs/README.fr.md`.
- **Paquets / hors dépôt** : aucun.
- **Statut** : actif.

### Super+F2 : seulement les logiciels utilisés directement (15/12/2026)
- **Quoi** : 5e colonne facultative `auto` dans `aide/outils.txt` pour les paquets
  d'arrière-plan et les dépendances (services, pilotes, micrologiciels, polices, thèmes,
  bibliothèques, outils appelés par d'autres : grim, slurp, fd, ripgrep, matugen,
  pipewire…). Super+F2 (`outils`) n'affiche plus que les 27 logiciels lancés à la main ou
  avec lesquels on interagit (Hyprland, Quickshell, waybar, kitty, yazi, wlctl, bluetui,
  wiremix, Firefox, VS Code, git, snapper, sudo…) ; 78 masqués. Un paquet non suivi ou
  absent de outils.txt reste toujours affiché.
- **Voir tout** : `outils --tout` (ajouté à l'aide des commandes). `docs/logiciels.md` /
  `docs/packages.md` restent un inventaire complet : logiciels utilisés en clair, puis les 78
  autres dans une section repliée « Paquets d'arrière-plan et dépendances ».
- **Au passage** : description de grim corrigée (touche Impr écran, plus Suppr).
- **Fichiers dépôt** : `bin/outils`, `aide/outils.txt`, `aide/outils.en.txt`,
  `aide/raccourcis.txt`, `aide/raccourcis.en.txt`, `CLAUDE.md`.
- **Paquets / hors dépôt** : aucun.
- **Statut** : actif.

### cowsay et momoisay ; paquets locaux `pkgbuilds/` (15/12/2026)
- **Quoi** :
  - `cowsay` (dépôt officiel extra) : une vache dit le texte donné ;
  - `momoisay` 1.1.1 (https://github.com/Mon4sm/momoisay, GPL-3) : comme cowsay, avec Momoi de
    Blue Archive (`-a` animation, `-f` freestyle, une touche pour quitter). Ni dans les
    dépôts ni dans l'AUR : PKGBUILD local `pkgbuilds/momoisay/PKGBUILD` qui compile la version
    publiée depuis les sources (somme sha256 vérifiée, options de compilation d'Arch, pas de
    paquet `-debug`) et en fait un vrai paquet pacman, au lieu de l'installateur de l'auteur
    (copie d'un exécutable précompilé dans /usr/local/bin, inconnu de pacman).
- **Réinstallation** : `post-install.sh`, étape 10 : compile (makepkg, hors du dépôt, sans
  droits) puis installe (`pacman -U`, confirmé) chaque paquet de `pkgbuilds/` absent.
  `cowsay` est dans packages.txt (installé par install.sh).
- **outils** : un paquet de `pkgbuilds/` est reconnu comme « ajout personnel · PKGBUILD
  local » (et non AUR) ; légende de logiciels.md / packages.md complétée.
- **Vérifié** : `pacman -Q cowsay momoisay` ; `cowsay test` ; momoisay testé avant
  installation (bulle et dessin) ; aucun orphelin ; Super+F2 les affiche.
- **Fichiers dépôt** : `pkgbuilds/momoisay/PKGBUILD`, `post-install.sh`, `packages.txt`,
  `bin/outils`, `aide/outils.txt`, `aide/outils.en.txt`, `.gitignore`.
- **Hors dépôt** : `/usr/bin/momoisay` (paquet pacman).
- **Paquets** : `cowsay` `momoisay`
- **Statut** : actif.

### Astuce du jour, Momoi (Super+Maj+M, économiseur d'écran), commande `maj` (15/12/2026)
- **Astuce du jour** : `bin/astuce` tire au hasard une ligne de `docs/raccourcis.md` (raccourci
  ou commande, avec sa section) et la fait dire par un personnage de cowsay (14 animaux
  choisis). Lancée par `.zshrc` à l'ouverture de chaque terminal, sauf dans celui de VS Code
  et hors terminal (`-t 1`). `astuce yazi` : une astuce sur un thème. 25 ms.
  `PERL_UNICODE=SDA` : cowsay compte les caractères (é, →) et non les octets, bulle alignée.
- **Super+Maj+M** : Momoi animée (`momoisay -a`) dans un kitty flottant centré 900×600 ; une
  touche ou Super+Maj+M la ferme (`scripts/momoi.sh fenetre`, règle `momoi`).
- **Économiseur d'écran** : à 10 min sans activité, hypridle ouvre Momoi « freestyle »
  (`momoisay -f`) en plein écran (`momoi.sh veille`, règle `momoi-veille`) ; `on-resume` la
  ferme à la moindre activité (clavier, pavé tactile, souris). Fermée aussi juste avant le
  verrouillage (15 min) : pas d'animation derrière l'écran verrouillé. Désactivé pendant
  les vidéos (les lecteurs bloquent la mise en veille).
- **`maj`** : nouvelles d'Arch (`yay -Pw`) puis confirmation, `yay -Syu`, résultat dit par
  cowsay (nombre de paquets changés, ou dragon en cas d'échec), liste des `.pacnew` de /etc,
  et avertissement de redémarrage si le noyau a changé (modules du noyau en cours absents).
- **Vérifié** : `hyprctl configerrors` vide ; fenêtres testées en direct (plein écran
  1920×1080 puis fermée ; flottante 900×600 puis fermée) ; hypridle redémarré, 4 règles
  chargées ; messages de `maj` et détections (noyau, .pacnew) testés sans lancer la mise à
  jour ; astuce affichée dans un vrai terminal, absente hors terminal.
- **À tester par le propriétaire** : l'économiseur après 10 min et sa fermeture au pavé
  tactile ; une vraie mise à jour avec `maj`.
- **Fichiers dépôt** : `bin/astuce`, `bin/maj`, `.config/.zshrc`,
  `.config/hypr/scripts/momoi.sh`, `.config/hypr/rules.lua`, `.config/hypr/keybinds.lua`,
  `.config/hypr/hypridle.conf`, `post-install.sh`, `aide/raccourcis.txt`,
  `aide/raccourcis.en.txt`, `aide/hyprland.en.txt`, `README.md`, `docs/README.fr.md`.
- **Hors dépôt** : liens `~/.local/bin/astuce`, `~/.local/bin/maj` (créés par post-install.sh)
  et `~/.config/hypr/scripts/momoi.sh`.
- **Paquets** : aucun (cowsay et momoisay déjà installés).
- **Statut** : actif.

### Guide de mise à jour d'Arch (Super+F3) (15/12/2026)
- **Quoi** : `docs/mise-a-jour.md` (et sa traduction `docs/updating.md`), écrit à la main :
  quand mettre à jour, avant (fermer les applis, instantané facultatif), mettre à jour (`maj`,
  nouvelles d'Arch, questions, jamais d'interruption, règle d'or : pas de mise à jour
  partielle), après (vérifier les instantanés pre/post, redémarrer, `hyprctl configerrors`,
  .pacnew, orphelins, ne pas vider le cache), dépannage (console Ctrl+Alt+F2, `journalctl`,
  retour arrière `snapper undochange`, cas du noyau : `/boot` hors instantanés → réinstaller
  l'ancien noyau depuis le cache, clé USB d'Arch). 22 étapes à cocher, commandes exactes.
- **Super+F3** : `bin/guide-maj` met le guide en couleurs dans `less` (q pour quitter), dans
  la même fenêtre flottante que Super+F1 / F2 ; `guide-maj --en` : version anglaise. Liens
  ajoutés dans les README (documentation et tableau des raccourcis).
- **Vérifié** : `hyprctl configerrors` vide ; fenêtre testée (flottante 1100×650, guide
  affiché) ; rendu GitHub des deux guides (22 cases, 10 blocs de commandes) ; traduction
  de la description du raccourci présente.
- **Fichiers dépôt** : `docs/mise-a-jour.md`, `docs/updating.md`, `bin/guide-maj`,
  `.config/hypr/keybinds.lua`, `aide/hyprland.en.txt`, `aide/raccourcis.txt`,
  `aide/raccourcis.en.txt`, `post-install.sh`, `README.md`, `docs/README.fr.md`, `CLAUDE.md`.
- **Hors dépôt** : lien `~/.local/bin/guide-maj` (créé par post-install.sh).
- **Paquets** : aucun.
- **Statut** : actif.

### Fonds d'écran personnels ajoutés (15/12/2026)
- **Quoi** : 23 images (jpg, png, webp ; 1920×1080 à 8736×4896 ; 61 Mo) copiées du dossier
  `bg` d'un disque externe dans `wallpapers/`, droits 644 (le disque NTFS les marquait
  exécutables). Envoyées avec git depuis le PC : le site de GitHub refuse les envois par
  navigateur au-delà de 25 Mo par fichier (aucune image n'en approche ; git accepte jusqu'à
  100 Mo par fichier).
- **Vérifié** : types et dimensions avec `file` (ImageMagick n'a pas ses modules JPEG/PNG,
  facultatifs sous Arch) ; `wallpaper-random.sh` tire bien une de ces images (fond et
  couleurs changés). L'ancien fond de 43PR (`~/Pictures/ancien-fond-43PR-…`) ne sert plus.
- **Fichiers dépôt** : `wallpapers/*` (23 images).
- **Paquets / hors dépôt** : aucun.
- **Statut** : actif.

### Disques externes : icône dans waybar, ~/Disques et yazi (g m), commande `ejecter` (15/12/2026)
- **Constat** : un disque branché était bien monté par udiskie, mais dans
  `/run/media/<utilisateur>/<identifiant>` (disque NTFS sans nom), que yazi ne montre pas ;
  aucun moyen simple de le démonter.
- **Quoi** :
  - udiskie lancé avec `--smart-tray --appindicator` : icône dans la zone d'icônes de waybar,
    seulement quand un disque est branché ; clic : ouvrir, démonter, éjecter. waybar
    n'affiche que les icônes AppIndicator : `libayatana-appindicator` (que udiskie 2.8 sait
    utiliser ; l'ancienne `libappindicator-gtk3` n'existe plus dans les dépôts) ;
  - lien `~/Disques` → `/run/media/$USER` (visible dans yazi, Super+E) et raccourci yazi
    `g m` (`.config/yazi/keymap.toml`, nouveau fichier relié à la main) ;
  - `bin/ejecter` : liste les disques montés, `udiskie-umount -a -d` (démonter + couper
    l'alimentation), puis « tu peux débrancher » ; message d'aide si un fichier est encore
    ouvert.
- **Vérifié** : `pacman -Q libayatana-appindicator` ; module Python AyatanaAppIndicator3
  importable ; udiskie relancé (par Hyprland) : icône enregistrée auprès du gestionnaire
  d'icônes (Quickshell), état « Active », image « drive-removable-media-usb-panel » ; disque
  toujours monté ; yazi démarre sans erreur de config ; `~/Disques` montre le disque ;
  `hyprctl configerrors` vide. `ejecter` non lancé (il aurait démonté le disque).
- **À confirmer par le propriétaire** : l'icône visible dans waybar et son menu.
- **Fichiers dépôt** : `.config/hypr/hyprland.lua`, `.config/yazi/keymap.toml`, `bin/ejecter`,
  `post-install.sh`, `packages.txt`, `aide/outils.txt`, `aide/outils.en.txt`,
  `aide/raccourcis.txt`, `aide/raccourcis.en.txt`.
- **Hors dépôt** : liens `~/Disques`, `~/.local/bin/ejecter` (créés par post-install.sh),
  `~/.config/yazi/keymap.toml` (créé par install.sh lors d'une réinstallation).
- **Paquets** : `libayatana-appindicator`
- **Statut** : actif.

### Dossiers ouverts dans une fenêtre visible : « target is busy » au démontage (15/12/2026)
- **Constat** : « target is busy » en démontant le disque par l'icône d'udiskie. Cause : deux
  yazi **invisibles** ouverts sur le disque (16:33 et 16:42), lancés par `xdg-open` (« Ouvrir »
  d'udiskie). yazi étant l'application par défaut des dossiers (`yazi.desktop`, depuis le tri
  des paquets), `xdg-open` le lançait sans terminal (il ignore `Terminal=true`) : processus
  sans fenêtre, rattachés à tty1. Toute ouverture de dossier par une appli (Firefox
  « Afficher dans le dossier »…) avait le même défaut.
- **Quoi** : entrée `yazi-kitty.desktop` (`kitty -e yazi %f`, cachée du lanceur) définie
  comme application par défaut des dossiers (`xdg-mime default yazi-kitty.desktop
  inode/directory`, aussi dans post-install.sh).
- **Vérifié** : `xdg-mime query default inode/directory` → yazi-kitty.desktop ;
  `desktop-file-validate` sans erreur ; `xdg-open` d'un dossier → fenêtre kitty visible
  « Yazi: … » (yazi sur un vrai terminal), refermée.
- **Fichiers dépôt** : `home/.local/share/applications/yazi-kitty.desktop`, `post-install.sh`.
- **Hors dépôt** : lien `~/.local/share/applications/yazi-kitty.desktop`,
  `~/.config/mimeapps.list` (`inode/directory=yazi-kitty.desktop`).
- **Paquets** : aucun.
- **Statut** : actif.

### Sélecteur de fonds (Super+W) : s'ouvre sur le fond actuel (15/12/2026)
- **Constat** : le sélecteur (relancé à chaque Super+W) se plaçait toujours sur la case du
  milieu de la liste (`centerOnStart`), quel que soit le fond en cours.
- **Quoi** : il lit `~/.cache/43pr/last-wallpaper` (écrit par `commands.sh`, donc par le
  sélecteur et par le fond aléatoire du démarrage), cherche cette image dans la liste
  (chemin, sinon nom de fichier) et s'ouvre sur sa case (calcul de la case et de la rangée
  quand il y a 2 rangées) ; image introuvable : milieu, comme à l'origine. Seule
  modification du sélecteur de 43PR (demandée par le propriétaire).
- **Vérifié** : le sélecteur se charge sans erreur QML (« Configuration Loaded »). Case
  sélectionnée à confirmer visuellement par le propriétaire.
- **Vu au passage** : la miniature du fond .webp ne s'affiche pas (Qt sans module WebP :
  paquet `qt6-imageformats`) ; avertissement « Quickshell built against Qt 6.12.0 » (paquet
  officiel, reconstruit par Arch : se règle avec une prochaine mise à jour).
- **Fichiers dépôt** : `.config/quickshell/modules/wallpapers/shell.qml`.
- **Paquets / hors dépôt** : aucun.
- **Statut** : actif.

### Miniatures WebP dans le sélecteur de fonds : qt6-imageformats (15/12/2026)
- **Constat** : « Unsupported image format » pour la miniature de `qFEXUIo61J.webp` : Qt n'a
  pas de module WebP sans `qt6-imageformats` (le fond lui-même s'affichait, awww lit le WebP).
- **Quoi** : `qt6-imageformats` installé (modules WebP, TIFF, TGA, WBMP, ICNS).
- **Vérifié** : sélecteur relancé : plus d'erreur de décodage, « Configuration Loaded ».
- **Fichiers dépôt** : `packages.txt`, `aide/outils.txt`, `aide/outils.en.txt`.
- **Paquets** : `qt6-imageformats`
- **Statut** : actif.

### Astuce du jour : toujours la vache (15/12/2026)
- **Quoi** : `bin/astuce` n'utilise plus 14 personnages tirés au hasard, mais toujours la
  vache (personnage par défaut de cowsay), à la demande du propriétaire.
- **Vérifié** : trois astuces de suite, toutes avec la vache.
- **Fichiers dépôt** : `bin/astuce`.
- **Paquets / hors dépôt** : aucun.
- **Statut** : actif.

### Sélecteur de fonds : le clavier n'est plus perturbé par le pointeur (15/12/2026)
- **Constat** : au clavier, ← partait parfois vers la droite et Entrée appliquait un autre
  fond que celui choisi. Cause probable : dans le sélecteur, la case sous le pointeur devient
  la case sélectionnée (sans faire défiler la bande) ; au pavé tactile, un simple effleurement
  déplaçait la sélection sous le pointeur, puis les flèches partaient de cette case et Entrée
  la validait.
- **Quoi** : après une touche de navigation, le survol ne change plus la sélection tant que
  le pointeur n'a pas bougé de plus de 12 px ; le premier événement de survol (pointeur déjà
  posé sur la bande à l'ouverture) ne sélectionne rien. Clic et molette inchangés.
- **Vérifié** : le sélecteur se charge sans erreur ; navigation au clavier et validation
  confirmées par le propriétaire.
- **Fichiers dépôt** : `.config/quickshell/modules/wallpapers/shell.qml`.
- **Paquets / hors dépôt** : aucun.
- **Statut** : actif.

### Identité git demandée par post-install.sh, lien vers le guide d'installation (15/12/2026)
- **Constat** : l'étape 7 de `post-install.sh` réglait l'identité git du dépôt sur celle du
  propriétaire : quelqu'un qui réinstalle à partir de ce dépôt aurait signé ses commits à
  son nom.
- **Quoi** : l'étape 7 garde l'identité déjà réglée ; sinon elle demande le nom et
  l'adresse (Entrée vide = passer) et, si rien n'est saisi, affiche les commandes
  `git config` à taper plus tard. README.md et docs/README.fr.md renvoient vers le guide
  d'installation pas à pas (https://sac2riz.github.io/zenbook-install-guide/).
- **Vérifié** : `bash -n` ; étape 7 testée dans un dépôt temporaire (déjà réglée, saisie,
  Entrée vide). Aucune autre donnée personnelle dans les scripts ni dans system/.
- **Fichiers dépôt** : `post-install.sh`, `README.md`, `docs/README.fr.md`.
- **Paquets / hors dépôt** : aucun.
- **Statut** : actif.

### Deux restes de 43PR retirés : chemin de Spotify et cache Python (15/12/2026)
- **Constat** : `.config/spicetify/config-xpui.ini` faisait pointer `prefs_path` vers le
  dossier personnel de l'auteur d'origine (`/home/rp34/...`), et un fichier Python compilé
  (`.config/quickshell/scripts/__pycache__/spotify_cdp.cpython-314.pyc`) était suivi depuis
  avant l'ajout de `__pycache__/` au `.gitignore`.
- **Quoi** : `prefs_path` est laissé vide (spicetify retrouve alors seul le fichier prefs de
  Spotify) ; le `.pyc` n'est plus suivi (`git rm --cached`), `__pycache__/` reste ignoré.
- **Fichiers dépôt** : `.config/spicetify/config-xpui.ini`,
  `.config/quickshell/scripts/__pycache__/spotify_cdp.cpython-314.pyc` (plus suivi).
- **Paquets / hors dépôt** : aucun.
### Économiseur Momoi : la mise en veille ne se déclenchait plus (16/12/2026)
- **Constat** : ni Momoi, ni verrouillage, ni écran éteint, ni mise en veille. Journal
  d'hypridle : toutes les 10 min « Idled » puis « Resumed » dans la même seconde. Cause
  (testée avec un hypridle à part) : sur Hyprland 0.57, **l'ouverture et la fermeture d'une
  fenêtre comptent comme une activité** (avec ou sans focus ; `hyprctl dispatch` seul, non).
  La fenêtre Momoi réveillait donc hypridle, qui la refermait aussitôt et remettait tous les
  compteurs à zéro : boucle de 10 min, les étapes suivantes n'arrivaient jamais.
- **Quoi** :
  - `momoi.sh veille` ouvre Momoi puis, 1,5 s après, lance un **surveillant** (second
    hypridle, `hypr/momoi-veille.conf`) : moindre activité → `momoi.sh reveil` (ferme Momoi) ;
    5 min de plus → `momoi.sh verrou` (ferme Momoi, verrouille). Pas d'économiseur si l'écran
    est déjà verrouillé.
  - `hypridle.conf` : délais recalculés (le compteur repart à l'ouverture et à la fermeture
    de Momoi) : 600 Momoi, 900 verrouillage de secours, 900 écran éteint, 2700 mise en veille
    → en temps réel 10 min, 15 min, 30 min, 1 h.
  - `LockHost.qml` : commande `qs ipc call lock isLocked` (true/false).
- **Vérifié** : `isLocked` → false ; hypridle relancé (4 règles) ; surveillant testé 3 fois
  avec délais courts et verrouillage simulé : Momoi fermée, verrouillage, surveillant arrêté,
  aucun faux réveil. `hyprctl configerrors` vide.
- **Correctif (même jour)** : Momoi ne se fermait pas au geste (Super+Q nécessaire).
  Journal d'un surveillant de test : « Skipping onResumed: onTimeout was inhibited » :
  hypridle **ignore `on-resume` d'une règle sans `on-timeout`**. La règle d'1 s a reçu
  `on-timeout = true` (ne fait rien). Vérifié : geste simulé (ouverture d'une fenêtre) →
  Momoi fermée, surveillant arrêté. Geste réel : à confirmer par le propriétaire.
- **Fichiers dépôt** : `.config/hypr/scripts/momoi.sh`, `.config/hypr/momoi-veille.conf`
  (nouveau), `.config/hypr/hypridle.conf`, `.config/quickshell/modules/lock/LockHost.qml`.
- **Hors dépôt** : lien `~/.config/hypr/momoi-veille.conf`.
- **Paquets** : aucun.
- **Statut** : actif.

---

## Réinstallation

Sur une installation neuve d'Arch Linux (btrfs avec les sous-volumes `@`, `@home`, `@log`,
`@pkg`, `@snapshots` ; paquets de base : voir README.fr.md) :

```sh
sudo pacman -S --needed git
git clone https://github.com/Sac2Riz/zenbook-dotfiles.git ~/dotfiles
cd ~/dotfiles
./pre-install.sh     # fstab (subvolid), snapper + snap-pac, zram
./install.sh         # dépôt 43PR : paquets de packages.txt (AUR compris), liens de .config, services
./post-install.sh    # liens, fonds d'écran, réglages, applis par défaut, PAM, greetd
# redémarrer, puis dans la session :
gh auth login        # GitHub.com, HTTPS, navigateur : le jeton va dans le trousseau
gh auth status       # doit afficher (keyring)
```

Les deux scripts expliquent et font confirmer chaque étape système, et peuvent être relancés
(chaque étape vérifie si elle est déjà faite). Le détail de chaque étape est dans les
entrées ci-dessus et en commentaire dans les scripts.

**Règle pour les prochaines modifications** : toute étape de réinstallation nouvelle va
dans `pre-install.sh` ou `post-install.sh` (et non plus en commande à copier ici).
