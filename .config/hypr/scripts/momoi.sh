#!/usr/bin/env bash
# Momoi (momoisay) dans Hyprland (ajout personnel).
#   momoi.sh fenetre   Super+Maj+M : Momoi animée dans un kitty flottant ; si elle est déjà
#                      ouverte, la ferme (une touche dans la fenêtre la ferme aussi)
#   momoi.sh veille    économiseur d'écran : Momoi « freestyle » en plein écran
#                      (hypridle, après 10 min sans activité)
#   momoi.sh reveil    ferme l'économiseur d'écran (hypridle, à la moindre activité :
#                      clavier, pavé tactile, souris ; et juste avant le verrouillage)
# Règles des fenêtres (classes momoi / momoi-veille) : rules.lua.
command -v momoisay >/dev/null || exit 0

case "${1:-}" in
    fenetre)
        pkill -f "kitty --class momoi " && exit 0
        exec kitty --class momoi -o remember_window_size=no -e momoisay -a
        ;;
    veille)
        pgrep -f "kitty --class momoi-veille " >/dev/null && exit 0
        # Lancé par Hyprland (et non par le service hypridle) : la fenêtre a l'environnement
        # de la session.
        hyprctl dispatch 'hl.dsp.exec_cmd("kitty --class momoi-veille -o remember_window_size=no -e momoisay -f")' >/dev/null
        ;;
    reveil)
        pkill -f "kitty --class momoi-veille "
        exit 0
        ;;
    *)
        echo "usage : momoi.sh fenetre | veille | reveil" >&2
        exit 1
        ;;
esac
