#!/usr/bin/env bash
# Fond d'écran aléatoire au démarrage (ajout personnel).
# Tire une image au hasard dans ~/Pictures/Wallpapers (lien vers ~/dotfiles/wallpapers) et
# l'applique comme le sélecteur (Super+W) : commands.sh pose l'image, met à jour
# ~/.cache/43pr/last-wallpaper (écran de verrouillage) et lance le script de thème
# (couleurs matugen : kitty, GTK, Quickshell, waybar…).
# Images fixes seulement (pas de vidéo ni de GIF : batterie). Dossier vide : on garde le
# dernier fond (wallpaper-restore.sh).
dossier="$HOME/Pictures/Wallpapers"
scripts="$HOME/.config/hypr/scripts"
appliquer="$HOME/.config/quickshell/modules/wallpapers/commands.sh"

mapfile -d '' images < <(find -L "$dossier" -maxdepth 2 -type f \
    \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) -print0 2>/dev/null)

if (( ${#images[@]} == 0 )); then
    exec "$scripts/wallpaper-restore.sh"
fi

# évite de reprendre le même fond deux démarrages de suite (s'il y a le choix)
dernier="$(cat "$HOME/.cache/43pr/last-wallpaper" 2>/dev/null)"
choix="${images[RANDOM % ${#images[@]}]}"
if (( ${#images[@]} > 1 )); then
    while [[ "$choix" == "$dernier" ]]; do
        choix="${images[RANDOM % ${#images[@]}]}"
    done
fi

# attendre que le démon awww soit prêt (5 s au plus)
for _ in {1..20}; do
    awww query >/dev/null 2>&1 && break
    sleep 0.25
done

exec bash "$appliquer" "$choix" fade 1
