#!/usr/bin/env bash
# pre-install.sh — à lancer AVANT ./install.sh (ZenBook, voir README.md / docs/README.fr.md).
# Run BEFORE ./install.sh.
#
# Étapes (chacune expliquée puis confirmée) :
#   1. fstab : retire les « subvolid= » (sinon les retours en arrière snapper cassent le montage)
#   2. snapper + snap-pac : instantanés btrfs automatiques (avant install.sh, qui installe
#      beaucoup de paquets : snap-pac doit trouver la config « root »)
#   3. zram : mémoire d'échange compressée en RAM
#
# Prérequis : Arch Linux sur btrfs avec les sous-volumes @, @home, @log, @pkg, @snapshots,
# @snapshots monté sur /.snapshots ; dépôt cloné dans ~/dotfiles.
set -uo pipefail

DEPOT="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
SYS="$DEPOT/system"

titre()  { printf '\n\033[1;34m== %s ==\033[0m\n' "$*"; }
info()   { printf '   %s\n' "$*"; }
ok()     { printf '\033[32m   ✓ %s\033[0m\n' "$*"; }
alerte() { printf '\033[33m   ! %s\033[0m\n' "$*"; }
demander() {   # demander "question" → 0 si oui
    local r; read -r -p "   → $1 [O/n] " r
    [[ -z "$r" || "$r" =~ ^[oOyY] ]]
}

[[ $EUID -ne 0 ]] || { echo "Lance ce script avec ton utilisateur, pas en root (sudo est demandé quand il faut)."; exit 1; }
[[ "$DEPOT" == "$HOME/dotfiles" ]] || alerte "Le dépôt est dans $DEPOT et non ~/dotfiles : les liens symboliques attendent ~/dotfiles."
command -v pacman >/dev/null || { echo "Ce script est prévu pour Arch Linux."; exit 1; }

# ---------------------------------------------------------------- 1. fstab
titre "1. fstab : retrait des subvolid="
if grep -q 'subvolid=' /etc/fstab; then
    info "Lignes concernées :"; grep -n 'subvolid=' /etc/fstab | sed 's/^/     /'
    info "sudo sed retire « ,subvolid=NNN » de /etc/fstab (une copie /etc/fstab.avant-subvolid est gardée)."
    if demander "Modifier /etc/fstab ?"; then
        sudo cp /etc/fstab /etc/fstab.avant-subvolid && sudo sed -i 's/,subvolid=[0-9]*//' /etc/fstab && ok "fstab corrigé."
    fi
else
    ok "Aucun subvolid= dans /etc/fstab."
fi
info "À vérifier à la main : /boot en fmask=0077,dmask=0077 (modèle : $SYS/etc/fstab, UUID différents)."

# ---------------------------------------------------------------- 2. snapper
titre "2. snapper + snap-pac (instantanés du système)"
if sudo test -f /etc/snapper/configs/root; then
    ok "Config snapper « root » déjà présente."
elif ! findmnt -n /.snapshots >/dev/null; then
    alerte "/.snapshots n'est pas monté (sous-volume @snapshots) : étape sautée, à faire à la main."
else
    info "Installe snapper et snap-pac, crée la config « root » en gardant le sous-volume @snapshots,"
    info "copie la config de référence ($SYS/etc/snapper/configs/root) et active les minuteries."
    if demander "Configurer snapper ?"; then
        sudo pacman -S --needed snapper snap-pac &&
        sudo umount /.snapshots && sudo rmdir /.snapshots &&
        sudo snapper -c root create-config / &&
        sudo btrfs subvolume delete /.snapshots &&
        sudo mkdir /.snapshots && sudo mount -a &&
        sudo install -m 640 "$SYS/etc/snapper/configs/root" /etc/snapper/configs/root &&
        sudo systemctl enable --now snapper-timeline.timer snapper-cleanup.timer &&
        ok "snapper configuré." || alerte "Échec : vérifie avec « findmnt /.snapshots » et « sudo snapper list »."
    fi
fi

# ---------------------------------------------------------------- 3. zram
titre "3. zram (mémoire d'échange compressée)"
if [[ -n "$(swapon --noheadings --show=NAME 2>/dev/null | grep zram)" ]]; then
    ok "zram déjà actif."
else
    info "Installe zram-generator, copie $SYS/etc/systemd/zram-generator.conf et active zram0."
    if demander "Activer zram ?"; then
        sudo pacman -S --needed zram-generator &&
        sudo install -m 644 "$SYS/etc/systemd/zram-generator.conf" /etc/systemd/zram-generator.conf &&
        sudo systemctl daemon-reload && sudo systemctl start systemd-zram-setup@zram0 &&
        ok "zram actif." || alerte "Échec de l'activation de zram."
    fi
fi

titre "Suite"
info "Lance maintenant :  ./install.sh   puis   ./post-install.sh"
