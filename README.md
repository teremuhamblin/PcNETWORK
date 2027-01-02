<div align="center">

# 🌐 PcNETWORK

### Le réseau local simple, rapide et sécurisé — pour la maison et le petit bureau
[![CI](https://github.com/teremuhamblin/PcNETWORK/actions/workflows/ci.yml/badge.svg)](https://github.com/teremuhamblin/PcNETWORK/actions/workflows/ci.yml)

---

[![Licence MPL-2.0](https://img.shields.io/badge/licence-MPL--2.0-blue.svg)](LICENSE)
[![Documentation en français](https://img.shields.io/badge/docs-fran%C3%A7ais-0055A4.svg)](docs/README.md)

[![PR bienvenues](https://img.shields.io/badge/PR-bienvenues-brightgreen.svg)](.github/CONTRIBUTING.md)
[![Dernier commit](https://img.shields.io/github/last-commit/teremuhamblin/PcNETWORK?color=brightgreen)](https://github.com/teremuhamblin/PcNETWORK/commits/main)

---

**[🚀 Démarrage rapide](#-configuration-recommandée-en-résumé)** ·
**[📚 Documentation](docs/README.md)** ·
**[🧭 Guides](docs/guides/01-partage-imprimante-reseau.md)** ·
**[🛠️ Scripts](scripts/README.md)** ·
**[❓ FAQ](docs/faq.md)** ·
**[🗺️ Roadmap](ROADMAP.md)**

<img src="assets/schema-etoile.png" alt="Schéma de la topologie en étoile PcNETWORK" width="720">

</div>

> [!TIP]
> **Nouveau ici ?** Suivez la [checklist d'installation](docs/checklist-installation.md) pas à pas, puis lancez le [diagnostic](scripts/README.md) pour valider votre réseau en moins d'une minute.

## ✨ Pourquoi PcNETWORK ?

| 🎯 Objectif | 💡 La réponse PcNETWORK |
|---|---|
| ⚡ **Vitesse** | Ethernet Cat6 et switch Gigabit / 2,5 GbE pour les postes fixes |
| 🛡️ **Sécurité** | WPA3, VPN plutôt que ports ouverts, VLAN pour isoler invités et objets connectés |
| 🧩 **Simplicité** | Un seul routeur, un plan d'adressage clair, des réservations DHCP |
| 💾 **Fiabilité** | Sauvegarde 3-2-1, onduleur pour le NAS, rapports de diagnostic |
| 📖 **Pédagogie** | Guides illustrés, glossaire, FAQ et scripts commentés en français |

## 🚀 Configuration recommandée en résumé

Pour une maison ou un petit bureau, la meilleure configuration est une **topologie en étoile** :

```mermaid
flowchart TD
    NET([🌍 Internet]) --> R[📡 Box / routeur<br/>192.168.10.1]
    R -. Wi-Fi .-> M[📱 Portables · téléphones · invités]
    R --> S[🔀 Switch Gigabit / 2,5 GbE]
    S --> PC1[🖥️ PC 1]
    S --> PC2[🖥️ PC 2]
    S --> PC3[🖥️ PC 3]
    S --> NAS[💾 NAS / serveur de fichiers]
    S --> IMP[🖨️ Imprimante réseau]
    style NET fill:#0ea5e9,color:#fff
    style R fill:#7c3aed,color:#fff
    style S fill:#059669,color:#fff
    style NAS fill:#d97706,color:#fff
```

### 🤔 Pourquoi cette configuration ?

- Le routeur attribue automatiquement les adresses IP avec DHCP.
- Le switch relie les PC entre eux à pleine vitesse, sans passer par Internet pour les échanges locaux.
- Le câble Ethernet est plus stable et plus rapide que le Wi-Fi pour les PC fixes, les jeux, les sauvegardes et les transferts de fichiers.
- Le Wi-Fi reste réservé aux appareils mobiles et aux invités.

## 🧰 Matériel recommandé

| Élément | Recommandation |
|---|---|
| Routeur / box | Celui du fournisseur d'accès, ou un routeur Wi-Fi 6/6E/7 si la box est ancienne |
| Switch | 8 ou 16 ports Gigabit minimum ; 2,5 GbE si les PC et le NAS le supportent |
| Câbles | Ethernet Cat6 ou Cat6A, longueur adaptée, sans les plier fortement |
| PC fixes | Carte Ethernet Gigabit ou 2,5 GbE |
| Wi-Fi | WPA3 si possible, sinon WPA2-AES ; jamais WEP |
| Protection électrique | Multiprise parafoudre, et onduleur pour le NAS/serveur si les données sont importantes |

> [!WARNING]
> Évitez les anciens hubs : ils partagent la bande passante et sont dépassés. Un switch non administrable suffit pour débuter ; un switch administrable devient utile si vous voulez des VLAN.

## 🗂️ Plan d'adressage IP recommandé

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

> [!NOTE]
> Dans l'interface du routeur, créez des **réservations DHCP** pour le NAS, l'imprimante et le PC serveur. Ils garderont toujours la même adresse, sans configuration manuelle fragile sur chaque appareil.

## 🔌 Installation pas à pas

1. Placez le routeur et le switch dans un endroit ventilé, accessible, près des arrivées de câbles.
2. Branchez un câble Ethernet entre un port LAN du routeur et le switch.
3. Branchez chaque PC fixe au switch avec un câble Cat6.
4. Branchez le NAS et l'imprimante réseau au switch si possible.
5. Allumez le routeur, puis le switch, puis les PC.
6. Vérifiez que chaque PC reçoit une adresse en `192.168.10.x`.
7. Nommez les PC clairement : `PC-BUREAU`, `PC-SALON`, `PC-ATELIER`, `NAS-MAISON`.
8. Étiquetez les câbles des deux côtés : cela évite de longues recherches plus tard.

## 📂 Partage de fichiers

### 🪟 Windows

1. Définissez le réseau comme **Privé** dans les paramètres réseau.
2. Activez la découverte du réseau et le partage de fichiers uniquement sur le réseau privé.
3. Créez un compte utilisateur avec mot de passe sur le PC qui partage.
4. Partagez un dossier précis, pas tout le disque.
5. Donnez les droits au compte concerné : lecture seule si possible, lecture/écriture seulement si nécessaire.
6. N'activez jamais SMB1, ancien et dangereux.

Accès depuis un autre PC : `\\PC-BUREAU\Partage` ou `\\192.168.10.20\Partage`.

### 🐧 Linux

- Pour échanger avec Windows : Samba (SMB).
- Entre machines Linux : SSH/SFTP pour la simplicité, NFS pour un serveur de fichiers permanent.
- Protégez SSH avec une clé, et désactivez la connexion par mot de passe si vous savez gérer les clés.

## 🛡️ Sécurité indispensable

- Changez le mot de passe administrateur du routeur.
- Mettez à jour le firmware du routeur, du switch administrable et du NAS.
- Wi-Fi : WPA3 ou WPA2-AES, mot de passe long et unique, WPS désactivé.
- Créez un Wi-Fi invité séparé si le routeur le permet.
- Désactivez l'administration du routeur depuis Internet.
- Désactivez UPnP si vous n'en avez pas besoin ; n'ouvrez aucun port vers un PC sans raison précise.
- Pour accéder au réseau depuis l'extérieur, préférez un VPN comme WireGuard ou Tailscale plutôt qu'une redirection de port.
- Activez le pare-feu sur chaque PC et gardez le système à jour.
- Sauvegardez selon la règle 3-2-1 : 3 copies, 2 supports différents, 1 copie hors site ou dans le cloud.

## 🧱 Option avancée : VLAN

Avec un switch administrable et un routeur compatible, séparez :

| VLAN | Usage | Sous-réseau d'exemple |
|---|---|---|
| 10 | PC de confiance et NAS | `192.168.10.0/24` |
| 20 | Objets connectés, caméras et imprimantes | `192.168.20.0/24` |
| 30 | Invités | `192.168.30.0/24` |
| 40 | Serveurs / laboratoire | `192.168.40.0/24` |
| 99 | Administration des équipements réseau | `192.168.99.0/24` |

Les objets connectés et les invités ne doivent pas pouvoir atteindre les PC ni le NAS, sauf règle explicite.

## ✅ Tests à faire après installation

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

## 🩺 Dépannage rapide

| Problème | Vérifications |
|---|---|
| Pas d'adresse IP ou adresse `169.254.x.x` | Câble, port du switch, DHCP activé sur le routeur, redémarrage de la carte réseau |
| Internet OK mais PC invisibles | Réseau défini en Privé, découverte activée, pare-feu, même sous-réseau |
| Partage refusé | Compte et mot de passe, droits du partage et droits du dossier, horloge des PC synchronisée |
| Débit faible | Câble Cat5 ancien, port négocié en 100 Mb/s, Wi-Fi saturé, disque lent, test avec iperf3 |
| Conflit d'adresse IP | Deux appareils en IP fixe identique ; revenir au DHCP + réservations |
| Wi-Fi instable | Canal moins chargé, bande 5/6 GHz près du routeur, point d'accès filaire plutôt que répéteur |

## 📚 Documentation du projet

| 🧭 Parcours | 📄 Document | 🎯 Pour quoi faire |
|---|---|---|
| 🚀 Démarrer | [Checklist d'installation](docs/checklist-installation.md) | Brancher et configurer sans rien oublier |
| 🏗️ Comprendre | [Architecture](docs/architecture.md) | Topologie, matériel et plan d'adressage |
| 🪟 Windows | [Configuration Windows](docs/configuration-windows.md) | Réseau privé et partage SMB |
| 🐧 Linux | [Configuration Linux](docs/configuration-linux.md) | Samba, SSH/SFTP, NFS |
| 🍎 macOS | [Section macOS](docs/guides/07-section-macos.md) | SMB, Time Machine, imprimante |
| 🖨️ Imprimante | [Guide imprimante réseau](docs/guides/01-partage-imprimante-reseau.md) | IPP, AirPrint, CUPS |
| 💾 NAS | [Guide NAS](docs/guides/02-nas-smb-sauvegardes-droits.md) | Droits, snapshots, sauvegardes |
| 🧱 VLAN | [Guide VLAN](docs/guides/03-vlan-switch-pare-feu.md) | Segmentation et pare-feu |
| 🔐 VPN | [Guide VPN](docs/guides/04-vpn-wireguard-tailscale.md) | WireGuard et Tailscale |
| 🛟 Sauvegarde | [Guide 3-2-1](docs/guides/05-sauvegarde-3-2-1.md) | Ne plus jamais perdre un fichier |
| 📶 Wi-Fi | [Guide Wi-Fi](docs/guides/06-wifi-canaux-ap-mesh.md) | Canaux, points d'accès, mesh |
| 🏢 Bureau | [Guide petit bureau](docs/guides/08-petit-bureau.md) | 10 postes et plus |
| 🛡️ Sécurité | [Sécurité](docs/securite.md) | Le minimum indispensable |
| 🩺 Dépannage | [Dépannage](docs/depannage.md) | Diagnostic méthodique |
| 🖼️ Schémas | [Schémas réseau](docs/schemas-reseau.md) · [Interfaces illustrées](docs/captures.md) | Étoile, VLAN, routeur et NAS en images |
| 📄 Imprimable | [Guide complet PDF](docs/guide-complet.pdf) | Les 43 pages du guide, prêtes à imprimer |
| 📖 Référence | [Glossaire](docs/glossaire.md) · [FAQ](docs/faq.md) · [Structure du dépôt](docs/structure.md) | Vocabulaire et réponses rapides |
| 🛠️ Outils | [Scripts de diagnostic](scripts/README.md) · [Tests des scripts](docs/tests-scripts.md) | Vérifier et mesurer |
| 🤝 Communauté | [Contribuer](.github/CONTRIBUTING.md) · [Code de conduite](.github/CODE_OF_CONDUCT.md) · [Roadmap](ROADMAP.md) · [Changelog](CHANGELOG.md) | Participer au projet |

## ⚖️ Licence

Ce projet est publié sous licence [Mozilla Public License 2.0](LICENSE).

---

<div align="center">

**🌐 PcNETWORK** — conçu pour durer, documenté pour être partagé.

⭐ Si ce guide vous a aidé, une étoile sur le dépôt fait toujours plaisir !

</div>

## 🧩 Segmentation et plan d'adressage

- Réserver un VLAN par usage (postes de confiance, invités, objets connectés, administration) et ne router entre VLAN que les flux explicitement nécessaires.
- Documenter le plan d'adressage : sous-réseau, passerelle, plage DHCP et adresses fixes, hors plage DHCP pour les équipements d'infrastructure.
- Activer l'isolation des clients sur le SSID invités et vérifier, depuis ce VLAN, qu'aucune ressource interne n'est joignable.
- Sauvegarder la configuration du routeur et du switch après chaque changement validé, avec la date dans le nom du fichier.
