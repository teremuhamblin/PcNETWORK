# 🖨️ Guide de partage d'imprimante réseau

## ▶️ 1. Choisir la méthode
- **Impression directe (IP/Wi-Fi/Ethernet)** : l'imprimante a sa propre IP. Méthode la plus fiable.
- **Partage via un PC (SMB)** : le PC hôte doit rester allumé.
- **Serveur d'impression (CUPS, NAS, Raspberry Pi)** : idéal pour imprimantes USB anciennes.

## 🔌 2. Préparation
1. Connecter l'imprimante (Ethernet de préférence).
2. Lui réserver une adresse stable par **réservation DHCP** sur le routeur (par adresse MAC), dans la plage des équipements fixes, ex. `192.168.10.50`.
3. Noter le nom d'hôte et l'IP ; tester via `http://192.168.10.50` (interface web).

## 🪟 3. Windows
1. Paramètres > Bluetooth et appareils > Imprimantes et scanners > Ajouter.
2. Si non détectée : « Ajouter manuellement » > « Ajouter avec une adresse TCP/IP ».
3. Port : Standard TCP/IP, entrer l'IP. Installer le pilote constructeur.
4. Pour partager depuis un PC : Propriétés de l'imprimante > Partage > « Partager cette imprimante ». Les autres se connectent via `\\NOM-PC\Imprimante`.

## 🐧 4. Linux (CUPS)
```bash
sudo apt install cups
sudo usermod -aG lpadmin $USER
# Interface : http://localhost:631  > Administration > Ajouter une imprimante
```
Protocoles courants : `ipp://IP/ipp/print`, `socket://IP:9100`.

## 🍎 5. macOS
Voir la [section macOS](07-section-macos.md) : Réglages Système > Imprimantes > ajouter par IP (IPP / AirPrint).

## 📱 6. Smartphones
- AirPrint (iOS/macOS) et Mopria / Service d'impression par défaut (Android) fonctionnent si l'imprimante est sur le même réseau/VLAN (mDNS autorisé).

## 🧪 7. Dépannage
- Imprimante introuvable : vérifier même sous-réseau, pare-feu, mDNS/Bonjour entre VLAN.
- Travaux bloqués : redémarrer le spouleur d'impression depuis un terminal administrateur (`net stop spooler` puis `net start spooler`).
- Port 9100 (RAW), 631 (IPP), 515 (LPD) : à ouvrir si VLAN séparé.

## 🛡️ 8. Sécurité
Changer le mot de passe admin, désactiver WPS/protocoles inutiles (Telnet, FTP), mettre à jour le firmware, isoler dans un VLAN « IoT/Imprimantes ».

---

<div align="center">

[⬅️ Documentation](../README.md) · [📚 Sommaire](../README.md) · [🏠 Accueil](../../README.md) · [💾 NAS ➡️](02-nas-smb-sauvegardes-droits.md)

</div>
