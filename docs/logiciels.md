# Logiciels installés

🇬🇧 [English](packages.md) · 🇫🇷 [Français](logiciels.md)

> Généré automatiquement par `aide/generer-docs.sh` (crochet git pre-commit) : ne pas modifier à la main.

Les logiciels utilisés directement sur le ZenBook (29 des 109 paquets installés explicitement avec `pacman -Qqe`) : leur rôle, la commande pour les lancer et leur origine. Même contenu que **Super+F2** (commande `outils`). Les 80 paquets d'arrière-plan et dépendances sont repliés en fin de page.

**Origine** : *43PR* = base 43PR/dotfiles ; *ajout personnel* = ajouté dans `packages.txt` (section « Ajouts personnels ») ; *journal* = documenté dans [modifications.md](modifications.md) ; *AUR* = dépôt communautaire (installé avec yay) ; *PKGBUILD local* = compilé depuis `pkgbuilds/` par `post-install.sh` (dans aucun dépôt).

## Bureau Hyprland

| Paquet | Origine | Commande | Rôle |
|---|---|---|---|
| **hyprland** | 43PR | `Hyprland` | gestionnaire de fenêtres Wayland : le bureau lui-même |
| **quickshell** | 43PR | `qs` | lanceur, notifications, verrouillage, réglages (Super+I) ; sa barre est masquée |
| **waybar** | ajout personnel | `waybar` | barre du haut (clics : Wi-Fi, Bluetooth, son, notifications) |

## Terminal et fichiers

| Paquet | Origine | Commande | Rôle |
|---|---|---|---|
| **btop** | 43PR | `btop` | moniteur système : processus, CPU, mémoire |
| **cava** | 43PR | `cava` | visualiseur audio |
| **cmatrix** | 43PR | `cmatrix` | pluie de caractères façon Matrix (pour le plaisir) |
| **cowsay** | ajout personnel | `cowsay` | une vache dit votre texte (aussi cowthink) |
| **eza** | 43PR | `eza` | « ls » amélioré, avec icônes et couleurs |
| **fastfetch** | 43PR | `fastfetch` | résumé du système avec logo |
| **kitty** | 43PR | `kitty` | terminal (Super+T) |
| **man-db** | ajout personnel (journal) | `man` | pages de manuel des commandes |
| **momoisay** | ajout personnel · PKGBUILD local | `momoisay` | comme cowsay, avec Momoi (Blue Archive) ; -a animation, -f freestyle ; touche pour quitter |
| **nano** | ajout personnel (journal) | `nano` | éditeur de texte simple en terminal |
| **ncdu** | 43PR | `ncdu` | qu'est-ce qui prend de la place sur le disque ? |
| **unzip** | 43PR | `unzip` | décompresser les .zip |
| **yazi** | ajout personnel | `yazi` | gestionnaire de fichiers en terminal, avec aperçu des images et PDF |

## Réseau et Bluetooth

| Paquet | Origine | Commande | Rôle |
|---|---|---|---|
| **bluetui** | ajout personnel | `bluetui` | Bluetooth en terminal |
| **wlctl-bin** | ajout personnel · AUR | `wlctl` | Wi-Fi en terminal (attention : d supprime un réseau enregistré) |

## Son et multimédia

| Paquet | Origine | Commande | Rôle |
|---|---|---|---|
| **mpv** | 43PR | `mpv` | lecteur vidéo et audio |
| **wiremix** | ajout personnel | `wiremix` | mixeur audio en terminal |

## Développement

| Paquet | Origine | Commande | Rôle |
|---|---|---|---|
| **git** | ajout personnel (journal) | `git` | gestion de versions (dépôt ~/dotfiles) |
| **github-cli** | ajout personnel | `gh` | GitHub en ligne de commande (jeton dans le trousseau) |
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
| **intel-gpu-tools** | ajout personnel (journal) | `intel_gpu_top` | occupation de la carte graphique Intel |
| **snapper** | ajout personnel | `snapper` | instantanés du système (retour en arrière) |
| **sudo** | ajout personnel (journal) | `sudo` | lancer une commande en administrateur |

## Paquets d'arrière-plan et dépendances

<details>
<summary><b>80 paquets utilisés par le système ou par d'autres logiciels, sans être lancés à la main (services, pilotes, polices, thèmes, bibliothèques…)</b></summary>

| Paquet | Catégorie | Origine | Rôle |
|---|---|---|---|
| **adw-gtk-theme** | Bureau Hyprland | 43PR | thème des applis GTK 3 assorti à GNOME / libadwaita |
| **awww** | Bureau Hyprland | 43PR | affiche le fond d'écran (avec transitions) |
| **cliphist** | Bureau Hyprland | 43PR | historique du presse-papiers (Super+V) |
| **gammastep** | Bureau Hyprland | 43PR | filtre de lumière bleue le soir (mode nuit) |
| **gnome-themes-extra** | Bureau Hyprland | 43PR | thèmes GTK complémentaires (contraste élevé) |
| **grim** | Bureau Hyprland | 43PR | prend les captures d'écran (touche Impr écran) |
| **hypridle** | Bureau Hyprland | ajout personnel | veille auto : verrouille à 15 min, éteint l'écran à 30 min, met en veille à 1 h |
| **hyprpolkitagent** | Bureau Hyprland | 43PR | fenêtre de mot de passe quand une appli demande les droits administrateur |
| **libayatana-appindicator** | Bureau Hyprland | ajout personnel | icônes d'applis dans la barre (icône de disque d'udiskie) |
| **libnotify** | Bureau Hyprland | 43PR | envoi de notifications depuis les scripts |
| **matugen** | Bureau Hyprland | 43PR | génère les couleurs du thème à partir du fond d'écran |
| **otf-font-awesome** | Bureau Hyprland | 43PR | police d'icônes (barre) |
| **papirus-folders** | Bureau Hyprland | 43PR · AUR | change la couleur des dossiers Papirus |
| **papirus-icon-theme** | Bureau Hyprland | 43PR | jeu d'icônes Papirus |
| **slurp** | Bureau Hyprland | 43PR | sélection d'une zone à la souris (captures) |
| **ttf-iosevka-nerd** | Bureau Hyprland | 43PR | police à chasse fixe Iosevka avec icônes |
| **ttf-jetbrains-mono-nerd** | Bureau Hyprland | 43PR | police du terminal (JetBrains Mono + icônes) |
| **ttf-roboto-mono** | Bureau Hyprland | 43PR | police à chasse fixe Roboto Mono |
| **ttf-tabler-icons** | Bureau Hyprland | 43PR · AUR | police d'icônes (barre, Quickshell) |
| **wl-clipboard** | Bureau Hyprland | 43PR | copier / coller en ligne de commande |
| **xdg-desktop-portal-gtk** | Bureau Hyprland | 43PR | fenêtres « Ouvrir / Enregistrer » des applis |
| **xdg-desktop-portal-hyprland** | Bureau Hyprland | 43PR | partage d'écran et captures pour les applis (visio…) |
| **xdg-user-dirs** | Bureau Hyprland | 43PR | crée les dossiers Documents, Images, Téléchargements… |
| **xdg-utils** | Bureau Hyprland | 43PR | ouvre fichiers et liens avec la bonne appli |
| **xorg-xwayland** | Bureau Hyprland | 43PR | fait tourner les anciennes applis X11 sous Wayland |
| **zenity** | Bureau Hyprland | 43PR | boîtes de dialogue graphiques pour les scripts |
| **7zip** | Terminal et fichiers | ajout personnel | archives 7z, zip, rar… (aperçus yazi) |
| **fd** | Terminal et fichiers | ajout personnel | recherche de fichiers par nom, rapide (utilisé par yazi) |
| **ffmpegthumbnailer** | Terminal et fichiers | 43PR | vignettes des vidéos (aperçus) |
| **fzf** | Terminal et fichiers | ajout personnel | recherche floue interactive (raccourcis, outils, yazi) |
| **gvfs** | Terminal et fichiers | 43PR | corbeille, disques et partages réseau des applis GTK (fenêtres Ouvrir / Enregistrer) |
| **jq** | Terminal et fichiers | ajout personnel | lecture de JSON dans les scripts (compteur de notifications de waybar) |
| **poppler** | Terminal et fichiers | ajout personnel | lecture des PDF (aperçus yazi) |
| **ripgrep** | Terminal et fichiers | ajout personnel | recherche de texte dans les fichiers (utilisé par yazi) |
| **starship** | Terminal et fichiers | 43PR | invite de commande (dossier, branche git…) |
| **udiskie** | Terminal et fichiers | ajout personnel | monte automatiquement les clés USB et disques (lancé avec Hyprland) |
| **zoxide** | Terminal et fichiers | ajout personnel | retient les dossiers fréquents (touche Z de yazi ; « z » non activé dans zsh) |
| **zsh** | Terminal et fichiers | 43PR | interpréteur de commandes (shell) |
| **zsh-autocomplete** | Terminal et fichiers | 43PR | complétion en direct pendant la frappe |
| **zsh-autosuggestions** | Terminal et fichiers | 43PR | suggestions grisées d'après l'historique (→ pour accepter) |
| **zsh-syntax-highlighting** | Terminal et fichiers | 43PR | couleurs des commandes tapées (rouge = commande inconnue) |
| **bluez** | Réseau et Bluetooth | 43PR | service Bluetooth |
| **bluez-utils** | Réseau et Bluetooth | 43PR | Bluetooth en ligne de commande |
| **networkmanager** | Réseau et Bluetooth | 43PR | gestion du Wi-Fi et des connexions |
| **ffmpeg** | Son et multimédia | 43PR | conversion et enregistrement audio / vidéo |
| **imagemagick** | Son et multimédia | 43PR | conversion et retouche d'images en ligne de commande |
| **pipewire** | Son et multimédia | 43PR | serveur audio et vidéo |
| **pipewire-audio** | Son et multimédia | 43PR | prise en charge audio de PipeWire |
| **pipewire-pulse** | Son et multimédia | 43PR | compatibilité avec les applis PulseAudio |
| **playerctl** | Son et multimédia | 43PR | lecture / pause / piste suivante (touches multimédia) |
| **sof-firmware** | Son et multimédia | ajout personnel (journal) | micrologiciel de la puce son du portable |
| **wireplumber** | Son et multimédia | 43PR | choisit les sorties / entrées audio |
| **base-devel** | Développement | ajout personnel (journal) | outils de compilation (nécessaires pour l'AUR) |
| **python-gobject** | Développement | 43PR | Python pour GTK (scripts du thème, navigateur par défaut) |
| **base** | Système | ajout personnel (journal) | socle minimal d'Arch Linux |
| **brightnessctl** | Système | 43PR | luminosité écran et rétroéclairage clavier |
| **btrfs-progs** | Système | ajout personnel (journal) | outils du système de fichiers btrfs |
| **dmidecode** | Système | 43PR | informations sur le matériel |
| **gnome-keyring** | Système | ajout personnel | trousseau chiffré des mots de passe (jeton GitHub) |
| **greetd** | Système | ajout personnel | service d'écran de connexion au démarrage (tty1) |
| **greetd-tuigreet** | Système | ajout personnel | écran de connexion texte : identifiant, mot de passe, puis Hyprland |
| **intel-media-driver** | Système | ajout personnel (journal) | décodage vidéo matériel (vidéos moins gourmandes en batterie) |
| **intel-ucode** | Système | ajout personnel (journal) | correctifs du processeur Intel, chargés au démarrage |
| **linux** | Système | ajout personnel (journal) | noyau Linux |
| **linux-firmware** | Système | ajout personnel (journal) | micrologiciels du matériel (Wi-Fi, etc.) |
| **lm\_sensors** | Système | 43PR | températures du processeur (barre) |
| **mesa** | Système | ajout personnel (journal) | pilote graphique OpenGL |
| **power-profiles-daemon** | Système | 43PR | profils d'énergie (économie, équilibré, performance) |
| **snap-pac** | Système | ajout personnel | instantané automatique avant / après chaque pacman |
| **socat** | Système | 43PR | communication entre scripts et Hyprland |
| **upower** | Système | 43PR | état de la batterie (barre) |
| **vulkan-intel** | Système | ajout personnel (journal) | pilote graphique Vulkan (Intel) |
| **zram-generator** | Système | ajout personnel | mémoire d'échange compressée en RAM (zram) |
| **dconf** | Bibliothèques et dépendances (moins utiles au quotidien) | 43PR | base de réglages des applis GTK |
| **gsettings-desktop-schemas** | Bibliothèques et dépendances (moins utiles au quotidien) | 43PR | réglages communs des applis GTK |
| **gtk3** | Bibliothèques et dépendances (moins utiles au quotidien) | 43PR | bibliothèque graphique GTK 3 |
| **gtk4** | Bibliothèques et dépendances (moins utiles au quotidien) | 43PR | bibliothèque graphique GTK 4 |
| **qt6-5compat** | Bibliothèques et dépendances (moins utiles au quotidien) | 43PR | compatibilité Qt 5 (Quickshell) |
| **qt6-imageformats** | Bibliothèques et dépendances (moins utiles au quotidien) | ajout personnel | formats d'image en plus pour Qt : WebP, TIFF… (miniatures du sélecteur de fonds) |
| **qt6-wayland** | Bibliothèques et dépendances (moins utiles au quotidien) | 43PR | Qt sous Wayland (Quickshell) |

</details>
