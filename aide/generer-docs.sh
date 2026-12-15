#!/usr/bin/env bash
# Régénère les fichiers Markdown du dépôt à partir de la config réelle (ajout Kévin) :
#   keybinds.md / raccourcis.md   ← raccourcis --markdown [--en]  (Super+F1)
#   packages.md / logiciels.md    ← outils --markdown [--en]      (Super+F2)
# Lancé automatiquement avant chaque commit par .githooks/pre-commit (option --ajouter :
# ajoute les fichiers modifiés au commit). Ne bloque jamais un commit : en cas d'erreur, il
# prévient et garde les anciens fichiers.
DEPOT="$(cd "$(dirname "$(readlink -f "$0")")/.." && pwd)"
cd "$DEPOT" || exit 0

generer() {   # generer <fichier> <commande…>
    local f="$1"; shift
    local tmp; tmp="$(mktemp)"
    if "$@" > "$tmp" 2> "$tmp.err" && [[ -s "$tmp" ]]; then
        if ! cmp -s "$tmp" "$f"; then
            mv "$tmp" "$f"; chmod 644 "$f"; echo "generer-docs : $f mis à jour"
        fi
        [[ -s "$tmp.err" ]] && sed 's/^/generer-docs : /' "$tmp.err" >&2
    else
        echo "generer-docs : échec pour $f (ancien fichier gardé)" >&2
        sed 's/^/   /' "$tmp.err" >&2
    fi
    rm -f "$tmp" "$tmp.err"
}

generer raccourcis.md python3 bin/raccourcis --markdown
generer keybinds.md   python3 bin/raccourcis --markdown --en
generer logiciels.md  python3 bin/outils --markdown
generer packages.md   python3 bin/outils --markdown --en

if [[ "${1:-}" == --ajouter ]]; then
    git add raccourcis.md keybinds.md logiciels.md packages.md 2>/dev/null
fi
exit 0
