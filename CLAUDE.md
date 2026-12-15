Contexte
-Asus ZenBook Flip 13 UX362FA,i7-8565U,Intel UHD 620, 8Go de RAM, écran 1920x1080
-Arch Linux, btrfs + snapper (snap-pac actif), NetworkManager, PipeWire, shell zsh, yay installé
-Hyprland + Quickshell + waybar, dépôt public https://github.com/Sac2Riz/zenbook-dotfiles
 (basé sur 43PR/dotfiles, remote « upstream » en lecture), cloné dans ~/dotfiles
-Clavier AZERTY (fr), langue française
-Priorité à l'autonomie de la batterie : pas de fonds d'écran animés
-Fonds d'écran : dossier ~/dotfiles/wallpapers (fond aléatoire au démarrage)
-Les fichiers de ~/.config sont des liens symboliques vers ~/dotfiles/.config : toujours modifier les fichiers dans ~/dotfiles
-La config Hyprland est en Lua (hyprland.lua, keybinds.lua, rules.lua…) : respecter cette syntaxe (valeurs texte entre guillemets, virgules)
-Verrouillage d'écran : celui de Quickshell (`qs ipc call lock lock`), pas hyprlock

Règles
-Ne jamais déplacer le dossier ~/dotfiles (liens symboliques)
-Me demander avant toute commande sudo, en expliquant en une phrase ce qu'elle fait
-Avant de modifier un fichier, le lire et me montrer le changement prévu
-Après chaque modification de config Hyprland : `hyprctl reload` puis vérifier `hyprctl configerrors`
-Un commit git par tâche terminée, avec un message clair en français
-Après chaque tâche, mettre à jour ~/dotfiles/docs/modifications.md avant le commit :
 quoi, pourquoi (cause trouvée), fichiers du dépôt touchés, paquets installés,
 changements hors dépôt (copiés dans ~/dotfiles/system/ en reproduisant leur chemin),
 statut (actif / abandonné avec date) ; et la même entrée traduite en anglais dans docs/changes.md
-Réinstallation : toute nouvelle étape va dans pre-install.sh ou post-install.sh
 (expliquée, confirmée si sudo, sautée si déjà faite), plus en commande à copier
-Documentation bilingue : un raccourci ajouté à la main va dans aide/raccourcis.txt ET
 aide/raccourcis.en.txt ; une description Hyprland nouvelle (« -- aide: » ou devinée) dans
 aide/hyprland.en.txt ; un nouveau paquet dans aide/outils.txt ET aide/outils.en.txt,
 avec « | auto » en 5e colonne s'il tourne seul ou sert de dépendance (masqué dans Super+F2).
 docs/raccourcis.md, docs/keybinds.md, docs/logiciels.md, docs/packages.md sont générés par le crochet
 pre-commit (aide/generer-docs.sh) : ne pas les modifier à la main
-Guide de mise à jour (Super+F3) : docs/mise-a-jour.md ET docs/updating.md, écrits à la main,
 à garder identiques (commandes, étapes)
-README.md et docs/README.fr.md : courts (modèle 43PR) ; leurs tableaux de raccourcis
 sont écrits à la main : les mettre à jour si un de ces raccourcis change
-Un nouveau fichier dans ~/dotfiles/.config doit être relié dans ~/.config (ln -s), comme
 le ferait install.sh
-Nouveaux paquets : les ajouter à packages.txt dans la section « # Ajouts personnels »
-Logiciel absent des dépôts et de l'AUR : PKGBUILD local dans pkgbuilds/<nom>/ (sources
 d'une version publiée + sha256), installé par post-install.sh ; jamais d'exécutable copié à la main
-Ne jamais lancer d'outil réseau interactif (wlctl, nmtui, bluetui…) en test automatique :
 vérifier seulement qu'ils démarrent avec --version ou --help (incident du 14/12/2026,
 voir docs/modifications.md). Ne jamais écrire de mot de passe ni de nom (SSID) de
 réseau Wi-Fi, ni jeton, ni adresse e-mail personnelle dans le dépôt : il est public sur
 GitHub (identité git : adresse noreply)
