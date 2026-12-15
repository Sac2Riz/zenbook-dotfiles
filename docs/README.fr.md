<div align="center">

<h1>zenbook-dotfiles</h1>

<p>Arch Linux + Hyprland pour l'<b>ASUS ZenBook Flip 13 (UX362FA)</b>, clavier AZERTY</p>

<p><img src="https://img.shields.io/badge/HYPRLAND-0.57-667A82?style=flat&labelColor=101418" height="20" alt="Hyprland 0.57"></p>

<b><a href="#fonctionnalités">Fonctionnalités</a>  ·  <a href="#raccourcis">Raccourcis</a>  ·  <a href="#installation">Installation</a>  ·  <a href="#documentation">Documentation</a></b>

<p>🇬🇧 <a href="../README.md">English</a>  ·  🇫🇷 <b>Français</b></p>

</div>

<img width="2560" height="1704" alt="Capture d'écran du bureau" src="https://github.com/user-attachments/assets/89a45165-abf0-41b4-b02c-2dc39b3b83f7" />

## Fonctionnalités

- **Hyprland** (config Lua) + **Quickshell** : lanceur, notifications, verrouillage, menu d'alimentation, réglages
- **waybar** : clic sur le Wi-Fi, le Bluetooth ou le son pour ouvrir `wlctl`, `bluetui` ou `wiremix` en fenêtre flottante
- **Couleurs assorties au fond d'écran**, et un **fond aléatoire** pris dans [`wallpapers/`](../wallpapers) à chaque démarrage
- Écran de connexion **greetd**, verrouillage / extinction de l'écran / veille automatiques (hypridle)
- **Outils en terminal d'abord** : yazi, wlctl, bluetui, wiremix, btop
- Raccourcis adaptés à l'**AZERTY** et aux touches Fn du ZenBook
- Instantanés **btrfs + snapper** avant et après chaque pacman, swap zram

## Raccourcis

| Raccourci | Action |
| --- | --- |
| `Super + T` | Terminal |
| `Super + D` | Lanceur d'applications |
| `Super + E` | Gestionnaire de fichiers (yazi) |
| `Super + B` | Navigateur |
| `Super + Q` | Fermer la fenêtre |
| `Super + F` | Plein écran |
| `Super + Espace` | Fenêtre flottante (bascule) |
| `Super + & é " ' …` | Aller au bureau 1, 2, 3, 4… |
| `Super + Maj + & é " ' …` | Envoyer la fenêtre vers un bureau |
| `Super + W` | Choisir un fond d'écran |
| `Super + V` | Historique du presse-papiers |
| `Super + L` | Verrouiller l'écran |
| `Super + ²` | Menu d'alimentation |
| `Super + F1` / `F2` / `F3` | Raccourcis / logiciels installés / guide de mise à jour |

<details>
<summary><b>Plus de raccourcis</b></summary>

<br>

| Raccourci | Action |
| --- | --- |
| `Super + S` | Panneau latéral |
| `Super + I` | Réglages |
| `Super + C` | Notes et rappels |
| `Super + Maj + W` | Afficher / masquer la barre |
| `Super + :` | Thème sombre / clair |
| `Super + Maj + C` | Pipette de couleur |
| `Super + O` | Opacité de la fenêtre |
| `Super + M` | Couper le micro |
| `Super + Maj + M` | Momoi (momoisay) |
| `Super + ← ↑ → ↓` | Changer de fenêtre |
| `Super + Maj + ← ↑ → ↓` | Déplacer la fenêtre |
| `Super + Ctrl + ← ↑ → ↓` | Redimensionner la fenêtre |
| `Super + Ctrl` / `Super + Alt` (maintenus, glisser sur le pavé tactile) | Déplacer / redimensionner la fenêtre |
| `Super + molette` | Zoom avant / arrière |
| `Impr écran` / `Maj + Impr écran` | Capture d'écran (plein écran / zone) |
| `Fn + F7` | Rétroéclairage du clavier |

Liste complète : [raccourcis.md](raccourcis.md).

</details>

## Installation

Débutant sous Linux ? Suis le **[guide d'installation pas à pas](https://sac2riz.github.io/zenbook-install-guide/)** (français et anglais, de la clé USB jusqu'au bureau).

```bash
git clone https://github.com/Sac2Riz/zenbook-dotfiles.git ~/dotfiles
cd ~/dotfiles
./pre-install.sh     # fstab, snapper + snap-pac, zram
./install.sh         # paquets, liens de la config, services
./post-install.sh    # fonds d'écran, applis par défaut, trousseau, écran de connexion
```

Ensuite, redémarrer, se connecter, et lancer `gh auth login` si vous utilisez GitHub.

> [!important]
> **Ne jamais déplacer `~/dotfiles`** : chaque fichier de `~/.config` est un lien symbolique vers lui.

<details>
<summary><b>Installation de base d'Arch Linux (avant les scripts)</b></summary>

<br>

- UEFI, un chargeur de démarrage comme systemd-boot, un utilisateur du groupe `wheel`, NetworkManager activé.
- **btrfs** avec les sous-volumes `@` → `/`, `@home` → `/home`, `@log` → `/var/log`,
  `@pkg` → `/var/cache/pacman/pkg`, `@snapshots` → `/.snapshots`.
- Paquets (pacstrap) :

```bash
base linux linux-firmware intel-ucode btrfs-progs sudo nano man-db networkmanager git \
mesa vulkan-intel intel-media-driver sof-firmware intel-gpu-tools
```

</details>

## Documentation

[Raccourcis](raccourcis.md)  ·  [Logiciels installés](logiciels.md)  ·  [Mettre à jour Arch](mise-a-jour.md)  ·  [Journal des modifications](modifications.md)

## Crédits

- [**43PR/dotfiles**](https://github.com/43PR/dotfiles) : la base de cette configuration (MIT).
- [**cooxeo/waybar-config**](https://github.com/cooxeo/waybar-config) : la configuration de waybar.

Licence MIT, voir [LICENSE](../LICENSE).
