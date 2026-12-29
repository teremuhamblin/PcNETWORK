# Section macOS

## 1. Réseau de base
- Réglages Système > Réseau : Wi-Fi/Ethernet, DNS, IP manuelle, proxy.
- Terminal : `ifconfig`, `networksetup -listallhardwareports`, `scutil --dns`, `ping`, `traceroute`, `networkQuality`.
- Vider le cache DNS : `sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder`.

## 2. Imprimante réseau
1. Réglages Système > Imprimantes et scanners > Ajouter.
2. Onglet IP : adresse, protocole **IPP** (ou AirPrint / LPD), nom.
3. Utiliser « AirPrint » ou « Sélectionner un logiciel » pour le pilote.
4. Interface CUPS : `cupsctl WebInterface=yes` puis `http://localhost:631`.
Entre VLAN : autoriser mDNS (Bonjour, UDP 5353).

## 3. Partage SMB / NAS
- Finder > Aller > Se connecter au serveur (⌘K) > `smb://nas01/Commun`.
- Ajouter aux Éléments de connexion pour montage automatique.
- Accélérer les partages réseau : désactiver `.DS_Store` réseau :
`defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true`
- Privilégier SMB (AFP abandonné).

## 4. Time Machine vers NAS
1. Sur le NAS : activer le service Time Machine (SMB) et créer un quota.
2. Mac : Réglages Système > Général > Time Machine > Ajouter une sauvegarde.
3. Chiffrer la sauvegarde. Complément : copie hors site (règle 3-2-1).

## 5. VPN
- WireGuard : app officielle (App Store) > importer le `.conf`.
- Tailscale : app macOS (App Store ou site), connexion SSO, exit node optionnel.
- VPN natif : Réglages > VPN (IKEv2, L2TP).

## 6. VLAN et Wi-Fi
- Wi-Fi : sélectionner le SSID du VLAN voulu ; l'adresse MAC privée peut changer par réseau (Réglages > Wi-Fi > Détails > Adresse Wi-Fi privée), à désactiver si réservation DHCP par MAC.
- Diagnostic sans fil : maintenir ⌥ + clic sur l'icône Wi-Fi (RSSI, canal, débit) ; « Diagnostic sans fil » pour analyser les canaux.
- VLAN sur Mac (rare) : Réglages > Réseau > ... > Créer un VLAN (Ethernet).

## 7. Sécurité
FileVault activé, pare-feu activé (Réglages > Réseau > Pare-feu), partage de fichiers/écran désactivés si inutiles, mises à jour automatiques, utiliser un compte standard au quotidien.

## 8. Dépannage
- Partage SMB lent : vérifier la signature SMB, le câble et le Wi-Fi.
- Imprimante absente : vérifier Bonjour/mDNS et l'IP.
- `sudo ifconfig en0 down && sudo ifconfig en0 up` pour relancer l'interface.
