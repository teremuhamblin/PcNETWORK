# 🛟 Guide de sauvegarde 3-2-1

## 1. La règle
- **3** copies des données (l'original + 2 sauvegardes)
- **2** types de supports différents (ex. disque interne/NAS + disque externe)
- **1** copie hors site (cloud chiffré ou autre lieu)
Variante 3-2-1-1-0 : 1 copie hors ligne/immuable, 0 erreur après test de restauration.

## 💡 2. Exemple pour un foyer / petit projet
| Copie | Support | Outil |
|---|---|---|
| 1 | Données sur PC | - |
| 2 | NAS (snapshots) | Historique des fichiers, Time Machine, restic |
| 3 | Disque USB externe tournant | rsync / Hyper Backup |
| Hors site | Cloud chiffré (Backblaze B2, etc.) | rclone crypt, restic, Borg |

## 🛟 3. Quoi sauvegarder
Documents, photos, code (git + remote), bases de données (dump), configs (routeur, switch, NAS), gestionnaire de mots de passe, clés (WireGuard, SSH, GPG).

## 4. Outils
- **restic / Borg** : dédupliqué, chiffré, versionné.
- **rsync** : copie simple.
- **rclone** : synchronisation vers le cloud.

Exemple restic :
```bash
export RESTIC_REPOSITORY=/mnt/backup/restic
restic init
restic backup ~/Documents ~/Projets
restic forget --keep-daily 7 --keep-weekly 4 --keep-monthly 12 --prune
restic check
```
Planification : cron / systemd timer / Planificateur de tâches.

## 🏗️ 5. Principes
- **Automatiser** (jour/semaine).
- **Chiffrer** et sauvegarder la passphrase séparément.
- **Versionner** pour contrer ransomware et suppressions.
- **Isoler** : sauvegarde non montée en permanence ou immuable.
- **Surveiller** : alertes e-mail en cas d'échec.
- **Tester la restauration** chaque trimestre.

## 🗂️ 6. Plan de reprise
Documenter : où sont les sauvegardes, comment restaurer, mots de passe/clés, ordre de remise en route.

---

<div align="center">

[⬅️ 🔐 VPN](04-vpn-wireguard-tailscale.md) · [📚 Sommaire](../README.md) · [🏠 Accueil](../../README.md) · [📶 Wi-Fi ➡️](06-wifi-canaux-ap-mesh.md)

</div>
