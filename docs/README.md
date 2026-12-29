# 📚 Documentation PcNETWORK

Ce dossier contient la documentation détaillée du projet **PcNETWORK**. Il complète le [README principal](../README.md) avec un guide par thème pour relier plusieurs PC en réseau local (LAN), partager Internet, des fichiers et une imprimante, de façon simple, rapide et sécurisée.

## 📚 Sommaire

| Document | Contenu |
|---|---|
| [architecture.md](architecture.md) | Topologie en étoile, matériel, plan d'adressage IP, VLAN |
| [configuration-windows.md](configuration-windows.md) | Réseau privé, partage SMB, comptes et droits, accès aux partages |
| [configuration-linux.md](configuration-linux.md) | Samba, SSH/SFTP, NFS, sécurisation de SSH |
| [securite.md](securite.md) | Routeur, Wi-Fi, pare-feu, VPN, sauvegardes 3-2-1 |
| [depannage.md](depannage.md) | Diagnostic des pannes courantes, tests réseau, `iperf3` |
| [checklist-installation.md](checklist-installation.md) | Checklist du jour d'installation et inventaire du réseau |
| [tests-scripts.md](tests-scripts.md) | Tableau de tests manuels des scripts par système |

## 📚 Guides détaillés

| Guide | Contenu |
|---|---|
| [01-partage-imprimante-reseau.md](guides/01-partage-imprimante-reseau.md) | Imprimante réseau, CUPS, AirPrint, dépannage |
| [02-nas-smb-sauvegardes-droits.md](guides/02-nas-smb-sauvegardes-droits.md) | NAS, SMB, droits, snapshots et sauvegardes |
| [03-vlan-switch-pare-feu.md](guides/03-vlan-switch-pare-feu.md) | VLAN, switch administrable et règles de pare-feu |
| [04-vpn-wireguard-tailscale.md](guides/04-vpn-wireguard-tailscale.md) | Accès distant par WireGuard ou Tailscale |
| [05-sauvegarde-3-2-1.md](guides/05-sauvegarde-3-2-1.md) | Stratégie de sauvegarde 3-2-1 |
| [06-wifi-canaux-ap-mesh.md](guides/06-wifi-canaux-ap-mesh.md) | Canaux Wi-Fi, points d'accès filaires et mesh |
| [07-section-macos.md](guides/07-section-macos.md) | Réseau, imprimante, SMB, Time Machine et VPN sous macOS |
| [08-petit-bureau.md](guides/08-petit-bureau.md) | Petit bureau : 10 postes et plus, annuaire, PRA |

## 📖 Référence

| Document | Contenu |
|---|---|
| [faq.md](faq.md) | Questions fréquentes |
| [glossaire.md](glossaire.md) | Vocabulaire réseau expliqué simplement |
| [schemas-reseau.md](schemas-reseau.md) | Schémas illustrés : étoile et VLAN |
| [captures.md](captures.md) | Interfaces routeur, NAS, switch et Wi-Fi illustrées |
| [guide-complet.pdf](guide-complet.pdf) | Guide complet imprimable (PDF, 43 pages) |
| [structure.md](structure.md) | Arborescence du dépôt et conventions |

## Ordre de lecture conseillé

1. **Architecture** : comprendre la topologie et préparer le plan d'adressage.
2. **Configuration Windows** et/ou **Configuration Linux** : selon vos machines.
3. **Sécurité** : appliquer les réglages indispensables.
4. **Dépannage** : à consulter en cas de problème ou pour valider l'installation.

## 🎯 Résumé de la configuration recommandée

```text
Internet
   │
Box / routeur  ── Wi-Fi (portables, téléphones, invités)
   │
Switch Gigabit ou 2,5 GbE
   ├── PC fixes (Ethernet Cat6)
   ├── NAS ou PC serveur de fichiers
   └── Imprimante réseau
```

Réseau privé de référence : `192.168.10.0/24`, avec le routeur en `192.168.10.1`.

| Usage | Plage |
|---|---|
| Équipements fixes réservés (NAS, imprimante, serveur) | `192.168.10.10` à `192.168.10.99` |
| DHCP (PC et téléphones) | `192.168.10.100` à `192.168.10.199` |
| Tests et invités | `192.168.10.200` à `192.168.10.254` |

## ✨ Règles à retenir

- Privilégier le câble Ethernet pour les PC fixes, et le Wi-Fi pour les appareils mobiles et les invités.
- Utiliser des réservations DHCP plutôt que des IP fixes configurées à la main.
- Ne jamais activer SMB1 et ne jamais utiliser WEP.
- Préférer un VPN (WireGuard, Tailscale) à une redirection de port.
- Appliquer la règle de sauvegarde 3-2-1.

## 🧪 Diagnostic rapide

```powershell
# Windows
ipconfig
ping 192.168.10.1
ping PC-BUREAU
```

```bash
# Linux
ip a
ping 192.168.10.1
ping PC-BUREAU
```

Les scripts de diagnostic se trouvent dans le dossier [`scripts/`](../scripts/) à la racine du dépôt.

## Conventions

- Noms des machines explicites : `PC-BUREAU`, `PC-SALON`, `PC-ATELIER`, `NAS-MAISON`.
- Câbles étiquetés aux deux extrémités.
- Un fichier Markdown par thème, rédigé en français.
- Les commandes sont données pour Windows (PowerShell) et Linux/macOS (bash).

## ⚖️ Licence

Ce projet est publié sous licence [Mozilla Public License 2.0](../LICENSE).


