# 🧱 Guide VLAN détaillé (switch administrable, règles de pare-feu)

## 🏗️ 1. Pourquoi
Segmenter le réseau : limiter la propagation d'une compromission, isoler IoT/invités, réduire le broadcast.

## 🗂️ 2. Plan d'adressage exemple
| VLAN | Nom | Sous-réseau | Usage |
|---|---|---|---|
| 10 | LAN | 192.168.10.0/24 | PC, NAS |
| 20 | IoT | 192.168.20.0/24 | TV, caméras, imprimantes |
| 30 | Invités | 192.168.30.0/24 | Wi-Fi invités |
| 40 | Serveurs/Lab | 192.168.40.0/24 | Services |
| 99 | Management | 192.168.99.0/24 | Switchs, AP |

## 🏗️ 3. Concepts
- **Access (untagged)** : port pour un appareil, appartient à un VLAN.
- **Trunk (tagged, 802.1Q)** : lien portant plusieurs VLAN (switch↔routeur, switch↔AP).
- **PVID / VLAN natif** : VLAN des trames non taguées ; éviter d'utiliser VLAN 1.

## 4. Configuration switch (générique)
1. Créer les VLAN 10, 20, 30, 40, 99.
2. Port vers routeur/pare-feu : trunk, tagged 10,20,30,40,99.
3. Port vers AP Wi-Fi : trunk (management untagged 99, SSID tagged 10/20/30).
4. Ports PC : access VLAN 10 ; imprimante : access 20.
5. Changer le VLAN de management, désactiver ports inutilisés.

Exemple Cisco-like :
```
vlan 20
 name IoT
interface gi1/0/5
 switchport mode access
 switchport access vlan 20
interface gi1/0/24
 switchport mode trunk
 switchport trunk allowed vlan 10,20,30,40,99
```

## 🛡️ 5. Routeur / pare-feu
Créer une sous-interface par VLAN (ex. `eth0.20`), activer un serveur DHCP par VLAN, DNS local.

## 🛡️ 6. Règles de pare-feu (politique : refuser par défaut inter-VLAN)
| Source | Destination | Action |
|---|---|---|
| LAN (10) | Tous | Autoriser |
| IoT (20) | WAN | Autoriser |
| IoT (20) | LAN (10) | Bloquer |
| LAN (10) | Imprimante (IoT) ports 631, 9100 | Autoriser |
| Invités (30) | WAN seul (DNS+80/443) | Autoriser |
| Invités (30) | RFC1918 (privé) | Bloquer |
| Tous | Management (99) | Bloquer sauf admin PC |
Autorisez en tête les réponses aux connexions déjà établies (« established/related »), puis appliquez les règles ci-dessus ; tout le reste inter-VLAN est refusé.

Alias RFC1918 : 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16.

## 7. mDNS / AirPrint / Chromecast
Les VLAN coupent le multicast. Activer un **repeater mDNS / Avahi** entre LAN et IoT, avec règles limitées.

## 🧪 8. Tests
`ping`, `traceroute`, `nmap -sn 192.168.20.0/24` depuis chaque VLAN ; vérifier que Invités ne joint pas le LAN.

## ⚠️ 9. Pièges
- Oublier de tagger le VLAN sur le trunk.
- Se couper l'accès au switch en modifiant le VLAN de management : garder un accès console.
- Sauvegarder la config avant modification.

---

<div align="center">

[⬅️ 💾 NAS](02-nas-smb-sauvegardes-droits.md) · [📚 Sommaire](../README.md) · [🏠 Accueil](../../README.md) · [🔐 VPN ➡️](04-vpn-wireguard-tailscale.md)

</div>
