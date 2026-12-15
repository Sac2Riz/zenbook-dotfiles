# Logiciels installés

🇬🇧 [English](packages.md) · 🇫🇷 [Français](logiciels.md)

> Généré automatiquement par `aide/generer-docs.sh` (crochet git pre-commit) : ne pas modifier à la main.

Les 105 paquets installés explicitement (`pacman -Qqe`) sur le ZenBook, leur rôle, la commande pour les lancer et leur origine. Même contenu que **Super+F2** (commande `outils`).

**Origine** : *43PR* = base 43PR/dotfiles ; *ajout personnel* = ajouté dans `packages.txt` (section « Ajouts personnels ») ; *journal* = documenté dans [modifications.md](modifications.md) ; *AUR* = dépôt communautaire (installé avec yay).

## Bureau Hyprland

| Paquet | Origine | Commande | Rôle |
|---|---|---|---|
| **adw-gtk-theme** | 43PR |  | thème des applis GTK 3 assorti à GNOME / libadwaita |
| **awww** | 43PR | `awww` | affiche le fond d'écran (avec transitions) |
| **cliphist** | 43PR | `cliphist` | historique du presse-papiers (Super+V) |
| **gammastep** | 43PR | `gammastep` | filtre de lumière bleue le soir (mode nuit) |
| **gnome-themes-extra** | 43PR |  | thèmes GTK complémentaires (contraste élevé) |
| **grim** | 43PR | `grim` | prend les captures d'écran (touche Suppr) |
| **hypridle** | ajout personnel |  | veille auto : verrouille à 15 min, éteint l'écran à 30 min, met en veille à 1 h |
| **hyprland** | 43PR | `Hyprland` | gestionnaire de fenêtres Wayland : le bureau lui-même |
| **hyprpolkitagent** | 43PR |  | fenêtre de mot de passe quand une appli demande les droits administrateur |
| **libnotify** | 43PR | `notify-send` | envoi de notifications depuis les scripts |
| **matugen** | 43PR | `matugen` | génère les couleurs du thème à partir du fond d'écran |
| **otf-font-awesome** | 43PR |  | police d'icônes (barre) |
| **papirus-folders** | 43PR · AUR | `papirus-folders` | change la couleur des dossiers Papirus |
| **papirus-icon-theme** | 43PR |  | jeu d'icônes Papirus |
| **quickshell** | 43PR | `qs` | lanceur, notifications, verrouillage, réglages (Super+I) ; sa barre est masquée |
| **slurp** | 43PR | `slurp` | sélection d'une zone à la souris (captures) |
| **ttf-iosevka-nerd** | 43PR |  | police à chasse fixe Iosevka avec icônes |
| **ttf-jetbrains-mono-nerd** | 43PR |  | police du terminal (JetBrains Mono + icônes) |
| **ttf-roboto-mono** | 43PR |  | police à chasse fixe Roboto Mono |
| **ttf-tabler-icons** | 43PR · AUR |  | police d'icônes (barre, Quickshell) |
| **waybar** | ajout personnel | `waybar` | barre du haut (clics : Wi-Fi, Bluetooth, son, notifications) |
| **wl-clipboard** | 43PR | `wl-copy`, `wl-paste` | copier / coller en ligne de commande |
| **xdg-desktop-portal-gtk** | 43PR |  | fenêtres « Ouvrir / Enregistrer » des applis |
| **xdg-desktop-portal-hyprland** | 43PR |  | partage d'écran et captures pour les applis (visio…) |
| **xdg-user-dirs** | 43PR | `xdg-user-dirs-update` | crée les dossiers Documents, Images, Téléchargements… |
| **xdg-utils** | 43PR | `xdg-open` | ouvre fichiers et liens avec la bonne appli |
| **xorg-xwayland** | 43PR |  | fait tourner les anciennes applis X11 sous Wayland |
| **zenity** | 43PR | `zenity` | boîtes de dialogue graphiques pour les scripts |

## Terminal et fichiers

| Paquet | Origine | Commande | Rôle |
|---|---|---|---|
| **7zip** | ajout personnel | `7z` | archives 7z, zip, rar… (aperçus yazi) |
| **btop** | 43PR | `btop` | moniteur système : processus, CPU, mémoire |
| **cava** | 43PR | `cava` | visualiseur audio |
| **cmatrix** | 43PR | `cmatrix` | pluie de caractères façon Matrix (pour le plaisir) |
| **eza** | 43PR | `eza` | « ls » amélioré, avec icônes et couleurs |
| **fastfetch** | 43PR | `fastfetch` | résumé du système avec logo |
| **fd** | ajout personnel | `fd` | recherche de fichiers par nom, rapide (utilisé par yazi) |
| **ffmpegthumbnailer** | 43PR |  | vignettes des vidéos (aperçus) |
| **fzf** | ajout personnel | `fzf` | recherche floue interactive (raccourcis, outils, yazi) |
| **gvfs** | 43PR |  | corbeille, disques et partages réseau des applis GTK (fenêtres Ouvrir / Enregistrer) |
| **jq** | ajout personnel | `jq` | lecture de JSON dans les scripts (compteur de notifications de waybar) |
| **kitty** | 43PR | `kitty` | terminal (Super+T) |
| **man-db** | ajout personnel (journal) | `man` | pages de manuel des commandes |
| **nano** | ajout personnel (journal) | `nano` | éditeur de texte simple en terminal |
| **ncdu** | 43PR | `ncdu` | qu'est-ce qui prend de la place sur le disque ? |
| **poppler** | ajout personnel | `pdftotext` | lecture des PDF (aperçus yazi) |
| **ripgrep** | ajout personnel | `rg` | recherche de texte dans les fichiers (utilisé par yazi) |
| **starship** | 43PR | `starship` | invite de commande (dossier, branche git…) |
| **udiskie** | ajout personnel | `udiskie` | monte automatiquement les clés USB et disques (lancé avec Hyprland) |
| **unzip** | 43PR | `unzip` | décompresser les .zip |
| **yazi** | ajout personnel | `yazi` | gestionnaire de fichiers en terminal, avec aperçu des images et PDF |
| **zoxide** | ajout personnel | `zoxide` | retient les dossiers fréquents (touche Z de yazi ; « z » non activé dans zsh) |
| **zsh** | 43PR | `zsh` | interpréteur de commandes (shell) |
| **zsh-autocomplete** | 43PR |  | complétion en direct pendant la frappe |
| **zsh-autosuggestions** | 43PR |  | suggestions grisées d'après l'historique (→ pour accepter) |
| **zsh-syntax-highlighting** | 43PR |  | couleurs des commandes tapées (rouge = commande inconnue) |

## Réseau et Bluetooth

| Paquet | Origine | Commande | Rôle |
|---|---|---|---|
| **bluetui** | ajout personnel | `bluetui` | Bluetooth en terminal |
| **bluez** | 43PR |  | service Bluetooth |
| **bluez-utils** | 43PR | `bluetoothctl` | Bluetooth en ligne de commande |
| **networkmanager** | 43PR | `nmcli` | gestion du Wi-Fi et des connexions |
| **wlctl-bin** | ajout personnel · AUR | `wlctl` | Wi-Fi en terminal (attention : d supprime un réseau enregistré) |

## Son et multimédia

| Paquet | Origine | Commande | Rôle |
|---|---|---|---|
| **ffmpeg** | 43PR | `ffmpeg` | conversion et enregistrement audio / vidéo |
| **imagemagick** | 43PR | `magick` | conversion et retouche d'images en ligne de commande |
| **mpv** | 43PR | `mpv` | lecteur vidéo et audio |
| **pipewire** | 43PR |  | serveur audio et vidéo |
| **pipewire-audio** | 43PR |  | prise en charge audio de PipeWire |
| **pipewire-pulse** | 43PR |  | compatibilité avec les applis PulseAudio |
| **playerctl** | 43PR | `playerctl` | lecture / pause / piste suivante (touches multimédia) |
| **sof-firmware** | ajout personnel (journal) |  | micrologiciel de la puce son du portable |
| **wiremix** | ajout personnel | `wiremix` | mixeur audio en terminal |
| **wireplumber** | 43PR | `wpctl` | choisit les sorties / entrées audio |

## Développement

| Paquet | Origine | Commande | Rôle |
|---|---|---|---|
| **base-devel** | ajout personnel (journal) |  | outils de compilation (nécessaires pour l'AUR) |
| **git** | ajout personnel (journal) | `git` | gestion de versions (dépôt ~/dotfiles) |
| **github-cli** | ajout personnel | `gh` | GitHub en ligne de commande (jeton dans le trousseau) |
| **python-gobject** | 43PR |  | Python pour GTK (scripts du thème, navigateur par défaut) |
| **visual-studio-code-bin** | ajout personnel · AUR | `code` | VS Code, version Microsoft (extensions compatibles) |
| **yay-bin** | ajout personnel (journal) · AUR | `yay` | installe et met à jour les paquets de l'AUR |

## Internet et communication

| Paquet | Origine | Commande | Rôle |
|---|---|---|---|
| **discord** | ajout personnel | `discord` | discussions et appels |
| **firefox** | ajout personnel | `firefox` | navigateur web (Super+B) |

## Système

| Paquet | Origine | Commande | Rôle |
|---|---|---|---|
| **base** | ajout personnel (journal) |  | socle minimal d'Arch Linux |
| **brightnessctl** | 43PR | `brightnessctl` | luminosité écran et rétroéclairage clavier |
| **btrfs-progs** | ajout personnel (journal) | `btrfs` | outils du système de fichiers btrfs |
| **dmidecode** | 43PR | `dmidecode` | informations sur le matériel |
| **gnome-keyring** | ajout personnel |  | trousseau chiffré des mots de passe (jeton GitHub) |
| **greetd** | ajout personnel |  | service d'écran de connexion au démarrage (tty1) |
| **greetd-tuigreet** | ajout personnel | `tuigreet` | écran de connexion texte : identifiant, mot de passe, puis Hyprland |
| **intel-gpu-tools** | ajout personnel (journal) | `intel_gpu_top` | occupation de la carte graphique Intel |
| **intel-media-driver** | ajout personnel (journal) |  | décodage vidéo matériel (vidéos moins gourmandes en batterie) |
| **intel-ucode** | ajout personnel (journal) |  | correctifs du processeur Intel, chargés au démarrage |
| **linux** | ajout personnel (journal) |  | noyau Linux |
| **linux-firmware** | ajout personnel (journal) |  | micrologiciels du matériel (Wi-Fi, etc.) |
| **lm\_sensors** | 43PR | `sensors` | températures du processeur (barre) |
| **mesa** | ajout personnel (journal) |  | pilote graphique OpenGL |
| **power-profiles-daemon** | 43PR | `powerprofilesctl` | profils d'énergie (économie, équilibré, performance) |
| **snap-pac** | ajout personnel |  | instantané automatique avant / après chaque pacman |
| **snapper** | ajout personnel | `snapper` | instantanés du système (retour en arrière) |
| **socat** | 43PR | `socat` | communication entre scripts et Hyprland |
| **sudo** | ajout personnel (journal) | `sudo` | lancer une commande en administrateur |
| **upower** | 43PR | `upower` | état de la batterie (barre) |
| **vulkan-intel** | ajout personnel (journal) |  | pilote graphique Vulkan (Intel) |
| **zram-generator** | ajout personnel |  | mémoire d'échange compressée en RAM (zram) |

## Bibliothèques et dépendances (moins utiles au quotidien)

| Paquet | Origine | Commande | Rôle |
|---|---|---|---|
| **dconf** | 43PR |  | base de réglages des applis GTK |
| **gsettings-desktop-schemas** | 43PR |  | réglages communs des applis GTK |
| **gtk3** | 43PR |  | bibliothèque graphique GTK 3 |
| **gtk4** | 43PR |  | bibliothèque graphique GTK 4 |
| **qt6-5compat** | 43PR |  | compatibilité Qt 5 (Quickshell) |
| **qt6-wayland** | 43PR |  | Qt sous Wayland (Quickshell) |
