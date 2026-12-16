#!/usr/bin/env bash
# Momoi (momoisay) dans Hyprland (ajout personnel).
#   momoi.sh fenetre   Super+Maj+M : Momoi animée dans un kitty flottant ; si elle est déjà
#                      ouverte, la ferme (une touche dans la fenêtre la ferme aussi)
#   momoi.sh veille    économiseur d'écran (hypridle, 10 min sans activité) : Momoi
#                      « freestyle » en plein écran, puis surveillant momoi-veille.conf
#   momoi.sh reveil    ferme l'économiseur (surveillant : moindre activité)
#   momoi.sh verrou    ferme l'économiseur et verrouille (surveillant : 5 min de plus ;
#                      hypridle : 15 min, en secours)
# Sur Hyprland, ouvrir ou fermer une fenêtre compte comme une activité : le hypridle
# principal se croyait réveillé dès l'ouverture de Momoi (boucle, plus de verrouillage).
# D'où un second hypridle, lancé une fois la fenêtre ouverte.
# Règles des fenêtres (classes momoi / momoi-veille) : rules.lua.
SURVEILLANT="$HOME/.config/hypr/momoi-veille.conf"

arreter() {
    pkill -f "hypridle -c $SURVEILLANT"
    pkill -f "kitty --class momoi-veille "
    return 0
}

case "${1:-}" in
    fenetre)
        command -v momoisay >/dev/null || exit 0
        pkill -f "kitty --class momoi " && exit 0
        exec kitty --class momoi -o remember_window_size=no -e momoisay -a
        ;;
    veille)
        command -v momoisay >/dev/null || exit 0
        # Écran verrouillé : pas d'économiseur derrière (il relancerait la boucle)
        [ "$(qs ipc call lock isLocked 2>/dev/null)" = true ] && exit 0
        pgrep -f "kitty --class momoi-veille " >/dev/null && exit 0
        # Lancé par Hyprland (et non par le service hypridle) : la fenêtre a l'environnement
        # de la session.
        hyprctl dispatch 'hl.dsp.exec_cmd("kitty --class momoi-veille -o remember_window_size=no -e momoisay -f")' >/dev/null
        sleep 1.5    # la fenêtre est ouverte : son « activité » est passée
        pkill -f "hypridle -c $SURVEILLANT"
        setsid -f hypridle -c "$SURVEILLANT" >/dev/null 2>&1
        ;;
    reveil)
        arreter
        ;;
    verrou)
        arreter
        loginctl lock-session
        ;;
    *)
        echo "usage : momoi.sh fenetre | veille | reveil | verrou" >&2
        exit 1
        ;;
esac
