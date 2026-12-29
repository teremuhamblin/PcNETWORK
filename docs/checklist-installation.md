# Checklist d'installation — PcNETWORK

À cocher dans l'ordre, le jour où vous branchez le réseau.

## Avant de commencer

- [ ] Compter les appareils filaires (PC fixes, NAS, imprimante) et choisir un switch avec au moins 2 ports de libre
- [ ] Prévoir un câble Cat6/Cat6A par appareil, plus un câble de secours
- [ ] Noter le mot de passe administrateur du routeur et le mot de passe Wi-Fi
- [ ] Sauvegarder les fichiers importants avant de changer les partages

## Branchement

- [ ] Routeur et switch placés dans un endroit ventilé et accessible
- [ ] Câble Ethernet entre un port LAN du routeur et le switch
- [ ] Chaque PC fixe branché au switch en Cat6
- [ ] NAS et imprimante réseau branchés au switch si possible
- [ ] Étiquettes posées aux deux extrémités de chaque câble
- [ ] Allumage dans l'ordre : routeur, puis switch, puis PC

## Configuration du routeur

- [ ] Mot de passe administrateur changé
- [ ] Firmware à jour
- [ ] Réseau local en `192.168.10.0/24`, passerelle `192.168.10.1`
- [ ] DHCP activé, plage `192.168.10.100` à `192.168.10.199`
- [ ] Réservations DHCP créées pour le NAS, l'imprimante et le serveur (`192.168.10.10` à `192.168.10.99`)
- [ ] Wi-Fi en WPA3 (ou WPA2-AES), mot de passe long, WPS désactivé
- [ ] Wi-Fi invité séparé activé si disponible
- [ ] Administration depuis Internet désactivée, UPnP désactivé si inutile

## Sur chaque PC

- [ ] Adresse IP en automatique (DHCP)
- [ ] Nom clair donné au PC (ex. `PC-BUREAU`, `PC-SALON`)
- [ ] Réseau défini en **Privé** (Windows) et découverte du réseau activée
- [ ] Pare-feu activé, système à jour
- [ ] Partage limité à un dossier précis, avec compte et mot de passe
- [ ] SMB1 désactivé

## Tests finaux

- [ ] Chaque PC reçoit une adresse en `192.168.10.x`
- [ ] `ping 192.168.10.1` répond depuis chaque PC
- [ ] Les PC se voient entre eux (`ping PC-BUREAU`)
- [ ] Le dossier partagé s'ouvre depuis un autre PC
- [ ] Débit mesuré avec `iperf3` entre deux PC (environ 900 Mb/s utiles en Gigabit)
- [ ] Script de diagnostic lancé : `scripts/diagnostic-windows.ps1` (Windows) ou `scripts/diagnostic-linux.sh` (Linux/macOS)

## Inventaire du réseau

À remplir une fois, puis à mettre à jour à chaque ajout d'appareil.

| Appareil | Nom | Adresse IP | Adresse MAC | Port du switch | Câble |
|---|---|---|---|---|---|
| Routeur | | 192.168.10.1 | | — | |
| Switch | | — | — | — | |
| PC 1 | | | | | |
| PC 2 | | | | | |
| PC 3 | | | | | |
| NAS / serveur | | | | | |
| Imprimante | | | | | |

> Ne publiez pas cet inventaire rempli dans un dépôt public : il décrit votre réseau domestique (adresses IP et MAC).
