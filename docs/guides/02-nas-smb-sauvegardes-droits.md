# 💾 Guide NAS (SMB, sauvegardes, droits)

## 🏗️ 1. Concepts
- **SMB/CIFS** : protocole de partage de fichiers Windows/macOS/Linux. Utiliser SMB 3 minimum, désactiver SMB1.
- **Volume / dossier partagé / utilisateur / groupe** : la base de l'organisation.

## 🔌 2. Installation
1. Installer les disques, créer un RAID (RAID 1 ou 5/6 ; SHR chez Synology). **RAID n'est pas une sauvegarde.**
2. Système de fichiers : Btrfs ou ZFS (snapshots, intégrité) ou ext4.
3. Adresse stable par réservation DHCP (ex. `192.168.10.10`), nom d'hôte clair (`NAS-MAISON`), mises à jour automatiques.

## 🗂️ 3. Structure type
```
/Partage
  /Commun      (lecture/écriture : tous)
  /Famille     (groupe famille)
  /Documents-<user> (privé)
  /Backups     (machines clientes, Time Machine)
  /Media       (lecture seule pour la plupart)
```

## 4. Droits
- Un compte par personne, jamais de compte admin au quotidien.
- Créer des **groupes** et attribuer les droits aux groupes.
- Principe du moindre privilège : lecture seule par défaut.
- Désactiver l'accès invité. Activer la corbeille réseau.
- Linux/ACL : `chmod`, `chown`, `setfacl` ; Windows : onglet Sécurité NTFS + permissions de partage.

## 📂 5. Accès aux partages
- Windows : `\\NAS-MAISON\Commun` ; lecteur réseau persistant.
- macOS : Finder > Aller > Se connecter au serveur > `smb://NAS-MAISON/Commun`.
- Linux : `sudo mount -t cifs //NAS-MAISON/Commun /mnt/nas -o username=moi,vers=3.0` (le mot de passe est demandé ; ne le mettez jamais en clair dans une commande ou un script).

## 🐧 6. Exemple Samba (Linux)
```ini
[global]
  server min protocol = SMB3

[Commun]
  path = /srv/commun
  valid users = @famille
  read only = no
  create mask = 0660
  directory mask = 0770
```
`sudo smbpasswd -a utilisateur && sudo systemctl restart smbd`

## 🛟 7. Sauvegardes
- **Snapshots** planifiés (quotidiens, conservation 30 j).
- Sauvegarde du NAS vers un disque USB externe + un cloud chiffré (voir guide 3-2-1).
- Sauvegarde des postes vers le NAS (Windows File History, Time Machine, restic/Borg).
- Tester régulièrement une restauration.

## 🛡️ 8. Sécurité
2FA sur l'admin, ne pas exposer le NAS sur Internet (passer par VPN), alertes e-mail SMART, onduleur (UPS).

---

<div align="center">

[⬅️ 🖨️ Imprimante](01-partage-imprimante-reseau.md) · [📚 Sommaire](../README.md) · [🏠 Accueil](../../README.md) · [🧱 VLAN ➡️](03-vlan-switch-pare-feu.md)

</div>
