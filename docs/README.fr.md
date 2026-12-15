# zenbook-dotfiles

🇬🇧 [English](../README.md) · 🇫🇷 **Français**

<img width="2560" height="1704" alt="Capture d'écran du bureau" src="https://github.com/user-attachments/assets/89a45165-abf0-41b4-b02c-2dc39b3b83f7" />

Configuration Arch Linux pour l'**ASUS ZenBook Flip 13 (UX362FA)** : Hyprland + Quickshell + waybar,
clavier AZERTY, outils en terminal en priorité, réglée pour l'autonomie de la batterie.

Construite à partir de [**43PR/dotfiles**](https://github.com/43PR/dotfiles), avec la barre de [**cooxeo/waybar-config**](https://github.com/cooxeo/waybar-config).

Chaque modification apportée par-dessus est documentée dans [modifications.md](modifications.md).

## Documentation

| | Français | English |
|---|---|---|
| Tous les raccourcis (comme **Super+F1**) | [raccourcis.md](raccourcis.md) | [keybinds.md](keybinds.md) |
| Logiciels installés, leur rôle, leur origine (comme **Super+F2**) | [logiciels.md](logiciels.md) | [packages.md](packages.md) |
| Journal de toutes les modifications, avec la raison et les fichiers touchés | [modifications.md](modifications.md) | [changes.md](changes.md) |

Les listes des raccourcis et des logiciels sont **générées automatiquement** avant chaque commit (crochet git
`.githooks/pre-commit` → `aide/generer-docs.sh`) : les raccourcis Hyprland sont lus dans la config
elle-même, la documentation correspond donc toujours à la machine.

## Ce que ça donne

- **Hyprland** (config en Lua) avec les animations, sons et thème de 43PR.
- **Quickshell** pour le lanceur (Super+D), les notifications et leur panneau, l'écran de verrouillage, le
  menu d'alimentation, le sélecteur de fonds d'écran (Super+W) et les réglages (Super+I). Sa barre est
  masquée.
- **waybar** en haut (config cooxeo) : clic sur le Wi-Fi → `wlctl`, Bluetooth → `bluetui`, son →
  `wiremix`, chacun dans une fenêtre kitty flottante et centrée ; la cloche affiche le nombre de
  notifications et ouvre le panneau Quickshell ; le logo ouvre le menu d'alimentation.
- **Les couleurs suivent le fond d'écran** (matugen) : kitty, GTK, Quickshell et waybar.
- **Fond d'écran aléatoire à chaque démarrage**, tiré du dossier [`wallpapers/`](../wallpapers).
- **Écran de connexion** : greetd + tuigreet, puis Hyprland ; le trousseau GNOME (jeton GitHub) est
  déverrouillé par le mot de passe de connexion.
- **Écran de verrouillage** (Quickshell) sur le fond d'écran flouté. Veille automatique (hypridle) :
  verrouillage à 15 min, écran éteint à 30 min, mise en veille à 1 h.
- **Outils en terminal** : yazi (fichiers, Super+E), wlctl (Wi-Fi), bluetui (Bluetooth), wiremix (son),
  btop ; VS Code, Firefox, Discord.
- **AZERTY** : espaces de travail sur la rangée du haut sans Maj (Super+&, Super+é…), Verr. Maj donne
  aussi les chiffres, touches Fn du ZenBook (volume, luminosité, rétroéclairage du clavier).
- **Aide-mémoire dans le terminal** : `raccourcis` (Super+F1) et `outils` (Super+F2), avec recherche en
  direct.
- **Système** : btrfs + instantanés snapper avant/après chaque pacman (snap-pac), mémoire d'échange zram.

## Installation

### 1. Installation de base d'Arch Linux

Installer Arch Linux comme d'habitude (UEFI, un chargeur de démarrage comme systemd-boot), avec :

- **btrfs** sur la partition racine, avec les sous-volumes `@` → `/`, `@home` → `/home`, `@log` →
  `/var/log`, `@pkg` → `/var/cache/pacman/pkg`, `@snapshots` → `/.snapshots`
  (options de montage : `noatime,compress=zstd:3,ssd,discard=async,space_cache=v2`) ;
- ces paquets (pacstrap) :

```sh
base linux linux-firmware intel-ucode btrfs-progs sudo nano man-db networkmanager git \
mesa vulkan-intel intel-media-driver sof-firmware intel-gpu-tools
```

- un utilisateur dans le groupe `wheel` (sudo), NetworkManager activé.

### 2. Cette configuration

```sh
git clone https://github.com/Sac2Riz/zenbook-dotfiles.git ~/dotfiles
cd ~/dotfiles
./pre-install.sh     # fstab (sans subvolid=), snapper + snap-pac, zram
./install.sh         # installateur 43PR : packages.txt (AUR compris), liens de la config, services
./post-install.sh    # liens, fonds d'écran, réglages, applis par défaut, trousseau, écran de connexion greetd
```

Puis redémarrer, se connecter sur l'écran tuigreet, et dans la session :

```sh
gh auth login        # GitHub.com, HTTPS, navigateur : le jeton va dans le trousseau chiffré
gh auth status       # doit afficher « (keyring) »
```

Les deux scripts expliquent et font confirmer chaque étape système (sudo), et peuvent être relancés sans
risque : chaque étape vérifie d'abord si elle est déjà faite.

> **Ne jamais déplacer `~/dotfiles`** : chaque fichier de `~/.config` est un lien symbolique vers lui.

## Fonds d'écran

Mettre ses images (jpg, png, webp) dans [`wallpapers/`](../wallpapers). `~/Pictures/Wallpapers` est un lien
vers ce dossier : elles apparaissent dans le sélecteur (Super+W), et l'une d'elles est tirée au hasard à
chaque démarrage (les couleurs suivent). Les vidéos et GIF ne sont pas utilisés, pour la batterie.
Attention, ce dépôt est public : n'y mettre que des images qu'on a le droit de partager.

## Faire des modifications

Comme `~/.config` pointe vers `~/dotfiles`, modifier la configuration, c'est modifier le dépôt. Ensuite :

```sh
cd ~/dotfiles
git add -A && git commit -m "…"   # le crochet régénère les listes des raccourcis et des logiciels
git push
```

- Les fichiers hors de `~/.config` (dans `/etc`) sont copiés dans [`system/`](../system), avec leur chemin réel.
- Un nouveau paquet à garder va dans `packages.txt` (section « Ajouts personnels »).
- Une nouvelle étape de réinstallation va dans `pre-install.sh` ou `post-install.sh`.
- Chaque modification est notée dans `docs/modifications.md` et `docs/changes.md`.

## Confidentialité

Aucun secret n'est stocké ici : le jeton GitHub est dans le trousseau GNOME (`.config/gh/` est ignoré par
git), et aucun nom ni mot de passe de réseau Wi-Fi n'est jamais écrit dans le dépôt.

## Crédits

- [**43PR/dotfiles**](https://github.com/43PR/dotfiles) par 43PR : la base de cette configuration
  (Hyprland, Quickshell, thème, installateur), licence MIT.
- [**cooxeo/waybar-config**](https://github.com/cooxeo/waybar-config) par cooxeo : la configuration de
  waybar (adaptée : clics, icône de notifications, couleurs).
- Et les projets sur lesquels ils reposent : Hyprland, Quickshell, waybar, matugen, awww, kitty, yazi,
  wlctl, bluetui, wiremix, greetd/tuigreet…

## Licence

MIT, voir [LICENSE](../LICENSE) (copyright d'origine 43PR ; modifications par Sac2Riz).
