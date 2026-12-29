# PcNETWORK
[![CI](https://github.com/teremuhamblin/PcNETWORK/actions/workflows/ci.yml/badge.svg)](https://github.com/teremuhamblin/PcNETWORK/actions/workflows/ci.yml)

Guide pratique et recommandé pour relier plusieurs PC en réseau local (LAN), partager Internet, des fichiers et une imprimante, tout en gardant une configuration simple, rapide et sécurisée.

## Configuration recommandée en résumé

Pour une maison ou un petit bureau, la meilleure configuration est une **topologie en étoile** :

```text
Internet
   │
Box / routeur  ── Wi-Fi (PC portables, téléphones, invités)
   │
Switch Gigabit ou 2,5 GbE
   ├── PC 1 (câble Ethernet Cat6)
   ├── PC 2 (câble Ethernet Cat6)
   ├── PC 3 (câble Ethernet Cat6)
   ├── NAS ou PC serveur de fichiers
   └── Imprimante réseau
```

### Pourquoi cette configuration ?

- Le routeur attribue automatiquement les adresses IP avec DHCP.
- Le switch relie les PC entre eux à pleine vitesse, sans passer par Internet pour les échanges locaux.
- Le câble Ethernet est plus stable et plus rapide que le Wi-Fi pour les PC fixes, les jeux, les sauvegardes et les transferts de fichiers.
- Le Wi-Fi reste réservé aux appareils mobiles et aux invités.

## Matériel recommandé

| Élément | Recommandation |
|---|---|
| Routeur / box | Celui du fournisseur d'accès, ou un routeur Wi-Fi 6/6E/7 si la box est ancienne |
| Switch | 8 ou 16 ports Gigabit minimum ; 2,5 GbE si les PC et le NAS le supportent |
| Câbles | Ethernet Cat6 ou Cat6A, longueur adaptée, sans les plier fortement |
| PC fixes | Carte Ethernet Gigabit ou 2,5 GbE |
| Wi-Fi | WPA3 si possible, sinon WPA2-AES ; jamais WEP |
| Protection électrique | Multiprise parafoudre, et onduleur pour le NAS/serveur si les données sont importantes |

Évitez les anciens hubs : ils partagent la bande passante et sont dépassés. Un switch non administrable suffit pour débuter ; un switch administrable devient utile si vous voulez des VLAN.

## Plan d'adressage IP recommandé

Utilisez un réseau privé simple, par exemple `192.168.10.0/24`.

| Usage | Adresses |
|---|---|
| Passerelle / routeur | `192.168.10.1` |
| Équipements fixes réservés : NAS, imprimante, serveur | `192.168.10.10` à `192.168.10.99` |
| DHCP automatique pour PC et téléphones | `192.168.10.100` à `192.168.10.199` |
| Réserve pour tests ou invités | `192.168.10.200` à `192.168.10.254` |

Réglages à appliquer sur chaque PC en automatique :

- Adresse IP : automatique (DHCP)
- Masque de sous-réseau : `255.255.255.0`
- Passerelle par défaut : `192.168.10.1`
- DNS : l'adresse du routeur, ou un DNS public comme `1.1.1.1` et `9.9.9.9`

> Astuce : dans l'interface du routeur, créez des **réservations DHCP** pour le NAS, l'imprimante et le PC serveur. Ils garderont toujours la même adresse, sans configuration manuelle fragile sur chaque appareil.

## Installation pas à pas

1. Placez le routeur et le switch dans un endroit ventilé, accessible, près des arrivées de câbles.
2. Branchez un câble Ethernet entre un port LAN du routeur et le switch.
3. Branchez chaque PC fixe au switch avec un câble Cat6.
4. Branchez le NAS et l'imprimante réseau au switch si possible.
5. Allumez le routeur, puis le switch, puis les PC.
6. Vérifiez que chaque PC reçoit une adresse en `192.168.10.x`.
7. Nommez les PC clairement : `PC-BUREAU`, `PC-SALON`, `PC-ATELIER`, `NAS-MAISON`.
8. Étiquetez les câbles des deux côtés : cela évite de longues recherches plus tard.

## Partage de fichiers

### Windows

1. Définissez le réseau comme **Privé** dans les paramètres réseau.
2. Activez la découverte du réseau et le partage de fichiers uniquement sur le réseau privé.
3. Créez un compte utilisateur avec mot de passe sur le PC qui partage.
4. Partagez un dossier précis, pas tout le disque.
5. Donnez les droits au compte concerné : lecture seule si possible, lecture/écriture seulement si nécessaire.
6. N'activez jamais SMB1, ancien et dangereux.

Accès depuis un autre PC : `\\PC-BUREAU\Partage` ou `\\192.168.10.20\Partage`.

### Linux

- Pour échanger avec Windows : Samba (SMB).
- Entre machines Linux : SSH/SFTP pour la simplicité, NFS pour un serveur de fichiers permanent.
- Protégez SSH avec une clé, et désactivez la connexion par mot de passe si vous savez gérer les clés.

## Sécurité indispensable

- Changez le mot de passe administrateur du routeur.
- Mettez à jour le firmware du routeur, du switch administrable et du NAS.
- Wi-Fi : WPA3 ou WPA2-AES, mot de passe long et unique, WPS désactivé.
- Créez un Wi-Fi invité séparé si le routeur le permet.
- Désactivez l'administration du routeur depuis Internet.
- Désactivez UPnP si vous n'en avez pas besoin ; n'ouvrez aucun port vers un PC sans raison précise.
- Pour accéder au réseau depuis l'extérieur, préférez un VPN comme WireGuard ou Tailscale plutôt qu'une redirection de port.
- Activez le pare-feu sur chaque PC et gardez le système à jour.
- Sauvegardez selon la règle 3-2-1 : 3 copies, 2 supports différents, 1 copie hors site ou dans le cloud.

## Option avancée : VLAN

Avec un switch administrable et un routeur compatible, séparez :

| VLAN | Usage | Sous-réseau d'exemple |
|---|---|---|
| 10 | PC de confiance et NAS | `192.168.10.0/24` |
| 20 | Objets connectés, caméras et imprimantes | `192.168.20.0/24` |
| 30 | Invités | `192.168.30.0/24` |
| 40 | Serveurs / laboratoire | `192.168.40.0/24` |
| 99 | Administration des équipements réseau | `192.168.99.0/24` |

Les objets connectés et les invités ne doivent pas pouvoir atteindre les PC ni le NAS, sauf règle explicite.

## Tests à faire après installation

Sur Windows :

```powershell
ipconfig
ping 192.168.10.1
ping PC-BUREAU
```

Sur Linux ou macOS :

```bash
ip a        # Linux
ifconfig    # macOS / anciens systèmes
ping 192.168.10.1
ping PC-BUREAU
```

Pour mesurer le débit réel entre deux PC, utilisez `iperf3` : un PC en serveur, l'autre en client. En Gigabit filaire, on obtient généralement environ 900 Mb/s utiles ; en 2,5 GbE, environ 2,3 Gb/s.

Des scripts de diagnostic sont fournis dans `scripts/`.

## Dépannage rapide

| Problème | Vérifications |
|---|---|
| Pas d'adresse IP ou adresse `169.254.x.x` | Câble, port du switch, DHCP activé sur le routeur, redémarrage de la carte réseau |
| Internet OK mais PC invisibles | Réseau défini en Privé, découverte activée, pare-feu, même sous-réseau |
| Partage refusé | Compte et mot de passe, droits du partage et droits du dossier, horloge des PC synchronisée |
| Débit faible | Câble Cat5 ancien, port négocié en 100 Mb/s, Wi-Fi saturé, disque lent, test avec iperf3 |
| Conflit d'adresse IP | Deux appareils en IP fixe identique ; revenir au DHCP + réservations |
| Wi-Fi instable | Canal moins chargé, bande 5/6 GHz près du routeur, point d'accès filaire plutôt que répéteur |

## Documentation du projet

- [Sommaire de la documentation](docs/README.md)
- [Checklist d'installation](docs/checklist-installation.md)
- [Architecture](docs/architecture.md)
- [Configuration Windows](docs/configuration-windows.md)
- [Configuration Linux](docs/configuration-linux.md)
- [Sécurité](docs/securite.md)
- [Dépannage](docs/depannage.md)
- [Guides détaillés](docs/guides/01-partage-imprimante-reseau.md) : imprimante, NAS, VLAN, VPN, sauvegarde 3-2-1, Wi-Fi et macOS
- [Scripts de diagnostic](scripts/README.md)
- [Tests des scripts](docs/tests-scripts.md)
- [Feuille de route](ROADMAP.md) et [journal des modifications](CHANGELOG.md)
- [Contribuer](.github/CONTRIBUTING.md) et [code de conduite](.github/CODE_OF_CONDUCT.md)

## Licence

Ce projet est publié sous licence [Mozilla Public License 2.0](LICENSE).
