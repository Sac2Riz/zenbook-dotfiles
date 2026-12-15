# Mettre à jour Arch Linux

🇬🇧 [English](updating.md) · 🇫🇷 Français

Guide pas à pas pour ce ZenBook (aussi affiché par **Super+F3**). Arch est une distribution
« rolling » : les mises à jour arrivent en continu, il n'y a pas de grosse version à attendre.

## Quand ?

- [ ] **Environ une fois par semaine** (toutes les deux semaines, c'est bien aussi).
      Ne pas laisser passer plusieurs mois : plus le saut est grand, plus il est risqué.
- [ ] **Chargeur branché** : une coupure en pleine mise à jour est le pire cas.
- [ ] **Du temps devant soi** : pas juste avant d'avoir besoin du PC pour quelque chose d'important.

## 1. Avant

- [ ] Enregistrer son travail et **fermer Firefox, VS Code, Discord** (une appli mise à jour
      pendant qu'elle tourne peut mal se comporter jusqu'à son redémarrage).
- [ ] Les **instantanés snapper** sont automatiques : snap-pac en prend un juste avant et un
      juste après chaque mise à jour. Pour un repère en plus, avec un nom clair (facultatif) :

```
sudo snapper create -d "avant mise à jour"
```

## 2. Mettre à jour

```
maj
```

- [ ] `maj` affiche d'abord les **nouvelles d'Arch** : s'il y en a, les lire en entier avant
      de répondre « O ». Certaines demandent une commande à faire avant ou après.
      Elles sont aussi sur https://archlinux.org/news/
- [ ] Pendant la mise à jour, **lire les questions** : la réponse par défaut (en majuscule,
      `[Y/n]`) convient presque toujours. En cas de doute sur « Remove … ? » ou un conflit,
      répondre **n** et demander de l'aide.
- [ ] **Ne jamais interrompre** une mise à jour en cours (pas de Ctrl+C, pas d'extinction).
- [ ] Le message « momoisay … not in AUR » est normal (paquet local de `pkgbuilds/`).

Sans `maj` : `yay` (tout, AUR compris) ou `sudo pacman -Syu` (dépôts officiels seulement).

> ⚠️ **Règle d'or : jamais de mise à jour partielle.** Ne jamais lancer `sudo pacman -Sy` seul,
> ni `sudo pacman -Sy paquet`. Toujours tout mettre à jour d'abord, puis installer.

## 3. Après

- [ ] Vérifier que les instantanés **pre** et **post** de la mise à jour existent :

```
sudo snapper list | tail -4
```

- [ ] **Redémarrer** si `maj` le demande (noyau mis à jour). Le faire aussi après une mise à
      jour de `systemd`, `mesa`, `hyprland` ou `quickshell` (Super+² → Redémarrer).
- [ ] Après le redémarrage, vérifier la config Hyprland (rien ne doit s'afficher) :

```
hyprctl configerrors
```

- [ ] Fichiers **.pacnew** signalés par `maj` : une nouvelle version d'un fichier de config
      que pacman n'a pas écrasé. Ne pas les ignorer ni les supprimer au hasard : les comparer
      avec le fichier actuel (demander de l'aide si besoin) :

```
sudo diff /etc/fichier /etc/fichier.pacnew
```

- [ ] Dépendances devenues inutiles (orphelins) : les lister, et ne retirer que si la liste
      ne contient rien d'utile :

```
pacman -Qdtq
sudo pacman -Rns $(pacman -Qdtq)
```

- [ ] **Ne pas vider le cache des paquets** (`pacman -Scc`) : il garde les anciennes versions
      qui permettent de revenir en arrière. La place ne manque pas (disque de 476 Go).

## 4. Si quelque chose ne marche plus

**Hyprland ne démarre plus ou affiche des erreurs**

- [ ] **Ctrl+Alt+F2** : console de secours. Se connecter (identifiant + mot de passe).
- [ ] Erreurs du démarrage en cours :

```
journalctl -b -p err
```

- [ ] Lancer `claude` dans la console pour se faire aider.

**Revenir à l'état d'avant la mise à jour**

- [ ] Trouver la paire **pre / post** de la mise à jour (colonne « Pre # » de la ligne post) :

```
sudo snapper list
```

- [ ] Annuler les changements entre les deux (remplacer 41 et 42 par les bons numéros),
      puis redémarrer :

```
sudo snapper undochange 41..42
reboot
```

- [ ] ⚠️ **Si le noyau (`linux`) faisait partie de la mise à jour** : `/boot` n'est pas dans
      les instantanés, il garde le nouveau noyau. Avant de redémarrer, réinstaller l'ancien
      noyau depuis le cache (choisir l'avant-dernière version de la liste) :

```
ls /var/cache/pacman/pkg/linux-[0-9]*.pkg.tar.zst
sudo pacman -U /var/cache/pacman/pkg/linux-VERSION-x86_64.pkg.tar.zst
```

**Le PC ne démarre plus du tout**

- [ ] Démarrer sur une **clé USB d'installation d'Arch** (à préparer à l'avance :
      https://archlinux.org/download/) et demander de l'aide : depuis la clé, on peut
      réparer le système installé.
