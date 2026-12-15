#!/usr/bin/env bash
# post-install.sh — à lancer APRÈS ./install.sh (ZenBook, voir README.md / docs/README.fr.md).
# Run AFTER ./install.sh.
#
# Remet en place tout ce que install.sh (dépôt 43PR) ne fait pas, d'après docs/modifications.md :
#   partie utilisateur (sans sudo) : liens, applis par défaut, réglages Quickshell, fonds
#   d'écran, couleurs, identité git ;
#   partie système (sudo, chaque étape confirmée) : trousseau déverrouillé à la connexion
#   (PAM), écran de connexion greetd + tuigreet, paquets locaux de pkgbuilds/ (momoisay).
# Le script peut être relancé : chaque étape vérifie d'abord si elle est déjà faite.
set -uo pipefail

DEPOT="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
SYS="$DEPOT/system"

titre()  { printf '\n\033[1;34m== %s ==\033[0m\n' "$*"; }
info()   { printf '   %s\n' "$*"; }
ok()     { printf '\033[32m   ✓ %s\033[0m\n' "$*"; }
alerte() { printf '\033[33m   ! %s\033[0m\n' "$*"; }
demander() {
    local r; read -r -p "   → $1 [O/n] " r
    [[ -z "$r" || "$r" =~ ^[oOyY] ]]
}
lien() {   # lien <cible dans le dépôt> <chemin du lien>
    mkdir -p "$(dirname "$2")"
    if [[ -e "$2" && ! -L "$2" ]]; then
        mv "$2" "$2.avant-dotfiles" && alerte "$2 existait : gardé en $2.avant-dotfiles"
    fi
    ln -sfn "$1" "$2"
}

[[ $EUID -ne 0 ]] || { echo "Lance ce script avec ton utilisateur, pas en root."; exit 1; }
[[ "$DEPOT" == "$HOME/dotfiles" ]] || alerte "Le dépôt est dans $DEPOT et non ~/dotfiles : les liens symboliques attendent ~/dotfiles."

# ================================================================ partie utilisateur
titre "1. Shell, commandes et entrées du lanceur"
mkdir -p "$HOME/.local/share/zsh"
lien "$DEPOT/home/.zprofile" "$HOME/.zprofile"
for f in bluetui wlctl yazi-kitty; do
    lien "$DEPOT/home/.local/share/applications/$f.desktop" "$HOME/.local/share/applications/$f.desktop"
done
for c in raccourcis outils astuce maj guide-maj ejecter; do
    lien "$DEPOT/bin/$c" "$HOME/.local/bin/$c"
done
lien "/run/media/$USER" "$HOME/Disques"   # disques externes montés par udiskie (yazi : g m)
ok ".zprofile, ~/.local/share/zsh, bluetui/wlctl dans le lanceur, raccourcis, outils et guide-maj (Super+F1 / F2 / F3), astuce, maj, ejecter."

titre "2. Fonds d'écran"
if [[ -L "$HOME/Pictures/Wallpapers" ]]; then
    ok "~/Pictures/Wallpapers est déjà un lien."
else
    if [[ -d "$HOME/Pictures/Wallpapers" ]] && [[ -n "$(ls -A "$HOME/Pictures/Wallpapers")" ]]; then
        mv "$HOME/Pictures/Wallpapers" "$HOME/Pictures/Wallpapers.avant-dotfiles"
        alerte "Anciens fonds gardés dans ~/Pictures/Wallpapers.avant-dotfiles"
    else
        rm -rf "$HOME/Pictures/Wallpapers"
    fi
    mkdir -p "$HOME/Pictures"
    ln -s "$DEPOT/wallpapers" "$HOME/Pictures/Wallpapers"
    ok "~/Pictures/Wallpapers → $DEPOT/wallpapers (sélecteur Super+W et fond aléatoire au démarrage)."
fi
n=$(find "$DEPOT/wallpapers" -maxdepth 2 -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) | wc -l)
(( n > 0 )) && ok "$n fond(s) d'écran disponibles." || alerte "wallpapers/ est vide : ajoute des images pour avoir un fond."

titre "3. Réglages Quickshell (panneau de notifications à droite, 85 % de hauteur)"
etat="$HOME/.config/quickshell/state/sidepanel-state.json"
if [[ -e "$etat" ]]; then
    ok "Réglages du panneau déjà présents (non modifiés)."
else
    mkdir -p "$(dirname "$etat")"
    echo '{"panelSide": "right", "panelHeight": 85}' > "$etat"
    ok "Panneau : côté droit, hauteur 85 %."
fi

titre "4. Couleurs (waybar et autres applis) depuis la palette actuelle"
python3 "$HOME/.config/43pr/bin/theme.py" apply >/dev/null 2>&1 && ok "Couleurs générées." \
    || alerte "theme.py apply a échoué (relance-le dans une session Hyprland)."

titre "5. Applications par défaut"
xdg-mime default yazi-kitty.desktop inode/directory   # yazi dans une fenêtre kitty (xdg-open ignore Terminal=true)
env -u BROWSER xdg-settings set default-web-browser firefox.desktop 2>/dev/null
xdg-mime default firefox.desktop x-scheme-handler/http x-scheme-handler/https text/html application/xhtml+xml
ok "Dossiers : yazi ; navigateur : Firefox."

titre "6. Services utilisateur"
systemctl --user enable hypridle.service >/dev/null 2>&1 && ok "hypridle activé (veille automatique)." \
    || alerte "hypridle.service introuvable (paquet hypridle installé ?)."

titre "7. Identité git du dépôt (le nom et l'adresse qui signent tes commits)"
nom="$(git -C "$DEPOT" config user.name || true)"
mail="$(git -C "$DEPOT" config user.email || true)"
if [[ -n "$nom" && -n "$mail" ]]; then
    ok "git : $nom <$mail> (déjà réglé, non modifié)."
else
    info "Entrée sans rien taper = passer cette étape."
    info "Adresse conseillée : celle « noreply » de GitHub (Settings → Emails), pas ton adresse personnelle."
    read -r -p "   → Nom : " nom
    [[ -n "$nom" ]] && read -r -p "   → Adresse e-mail : " mail
    if [[ -n "$nom" && -n "$mail" ]]; then
        git -C "$DEPOT" config user.name "$nom"
        git -C "$DEPOT" config user.email "$mail"
        ok "git : $nom <$mail>."
    else
        alerte "Identité git non réglée. Pour le faire plus tard, dans ~/dotfiles :"
        info 'git config user.name "Ton nom"'
        info 'git config user.email "ton-adresse@users.noreply.github.com"'
    fi
fi
git -C "$DEPOT" config core.hooksPath .githooks
ok "Crochet git activé : docs/raccourcis.md, docs/keybinds.md, docs/logiciels.md, docs/packages.md régénérés à chaque commit."

# ================================================================ partie système
titre "8. Trousseau déverrouillé à la connexion (PAM login)"
if grep -q pam_gnome_keyring /etc/pam.d/login; then
    ok "/etc/pam.d/login contient déjà gnome-keyring."
else
    info "Copie $SYS/etc/pam.d/login dans /etc/pam.d/login (ancienne version gardée en login.avant-keyring)."
    if demander "Modifier /etc/pam.d/login ?"; then
        sudo cp /etc/pam.d/login /etc/pam.d/login.avant-keyring &&
        sudo install -m 644 "$SYS/etc/pam.d/login" /etc/pam.d/login && ok "PAM login à jour."
    fi
fi

titre "9. Écran de connexion greetd + tuigreet"
if systemctl is-enabled greetd.service >/dev/null 2>&1; then
    ok "greetd déjà activé."
else
    info "Installe greetd et tuigreet, copie la config et le PAM de $SYS/etc/, puis active greetd"
    info "au prochain démarrage (pas tout de suite : il prendrait la console tty1)."
    if demander "Installer et activer greetd ?"; then
        sudo pacman -S --needed greetd greetd-tuigreet &&
        sudo install -m 644 "$SYS/etc/greetd/config.toml" /etc/greetd/config.toml &&
        sudo install -m 644 "$SYS/etc/pam.d/greetd" /etc/pam.d/greetd &&
        sudo systemctl enable greetd.service && ok "greetd activé (au prochain démarrage)."
    fi
fi

titre "10. Paquets locaux de pkgbuilds/ (absents des dépôts et de l'AUR)"
for pkgbuild in "$DEPOT"/pkgbuilds/*/PKGBUILD; do
    [[ -f "$pkgbuild" ]] || continue
    nom="$(basename "$(dirname "$pkgbuild")")"
    if pacman -Q "$nom" >/dev/null 2>&1; then
        ok "$nom déjà installé."
        continue
    fi
    info "$nom : compilé depuis ses sources (makepkg, sans droits), puis installé avec pacman."
    if demander "Compiler et installer $nom ?"; then
        tmp="$(mktemp -d)"
        if (cd "$(dirname "$pkgbuild")" && BUILDDIR="$tmp/build" SRCDEST="$tmp" PKGDEST="$tmp/pkg" \
                makepkg --syncdeps --needed --noconfirm); then
            sudo pacman -U --needed "$tmp"/pkg/"$nom"-*.pkg.tar.zst && ok "$nom installé."
        else
            alerte "Échec de la compilation de $nom."
        fi
        rm -rf "$tmp"
    fi
done

# ================================================================ fin
titre "Terminé — à faire ensuite"
info "1. Redémarrer : écran de connexion tuigreet, puis Hyprland."
info "2. Dans la nouvelle session : gh auth login  (GitHub.com, HTTPS, navigateur) ;"
info "   le jeton va dans le trousseau. Vérifier : gh auth status  → « (keyring) »."
info "3. Super+F1 : raccourcis ; Super+F2 : logiciels installés."
