# 📸 Interfaces routeur, NAS, switch et Wi-Fi

> [!NOTE]
> Les visuels ci-dessous sont des **illustrations schématiques** d'interfaces génériques, créées pour PcNETWORK. Ce ne sont pas des captures d'écran de marques réelles : chaque fabricant (box opérateur, Synology, QNAP, TP-Link, Ubiquiti…) présente les mêmes réglages avec une mise en page différente. Cherchez les **libellés** indiqués, pas l'emplacement exact des boutons.

## 🌐 Routeur / Box — DHCP et réservations

![Interface routeur : LAN, réservations DHCP, Wi-Fi WPA3 et sécurité](../assets/captures/interface-routeur.svg)

À régler, dans cet ordre :

1. **Réseau local** : adresse du routeur `192.168.10.1`, masque `/24`.
2. **Plage DHCP** : `192.168.10.100` → `192.168.10.199`.
3. **Réservations DHCP** : NAS `.20`, imprimante `.30`, serveur `.40` (par adresse MAC).
4. **Wi-Fi** : WPA3 (ou WPA2-AES), mot de passe long, **WPS désactivé**.
5. **Sécurité** : aucune redirection de port inutile, accès distant par VPN uniquement.

## 💾 NAS — partages SMB et sauvegarde

![Interface NAS : dossiers partagés, utilisateurs, sauvegarde 3-2-1 et instantanés](../assets/captures/interface-nas.svg)

1. **Dossiers partagés** en SMB, **SMB1 désactivé**, droits par dossier.
2. **Un compte par personne**, mot de passe fort et double authentification.
3. **Sauvegarde 3-2-1** : copie locale + copie hors site, test de restauration mensuel.
4. **Instantanés quotidiens** conservés 30 jours contre les ransomwares.

## 🏷️ Switch administrable — VLAN

![Interface switch : VLAN 10/20/30/40/99, ports et règles inter-VLAN](../assets/captures/interface-switch-vlan.svg)

1. Créer les VLAN **10** (PC), **20** (IoT), **30** (invités), **40** (serveurs), **99** (gestion).
2. Ports d'accès dans le VLAN de l'équipement branché ; **trunk** vers le routeur.
3. Règles inter-VLAN : invités et IoT n'accèdent pas aux PC de confiance.

## 📶 Point d'accès Wi-Fi — canaux

![Interface Wi-Fi : SSID, canaux conseillés, clients et couverture](../assets/captures/interface-wifi.svg)

1. **2,4 GHz** : canal 1, 6 ou 11 uniquement. **5 GHz** : largeur 80 MHz.
2. SSID invités **isolé** du réseau principal.
3. AP câblé, placé au centre du logement ; un AP par étage si besoin.

## 📷 Ajouter vos vraies captures

Vous pouvez remplacer ces illustrations par des captures de vos équipements dans `assets/captures/`. Avant de publier une capture, vérifiez qu'elle ne montre **aucune** information personnelle :

- [ ] Aucun mot de passe, clé Wi-Fi ou QR code de connexion
- [ ] Aucun numéro de série, adresse MAC complète ou identifiant opérateur
- [ ] Aucun nom de famille dans les SSID, noms de PC ou dossiers
- [ ] Adresses IP publiques masquées (les IP locales du plan `192.168.10.0/24` sont sans risque)

---

<div align="center">

[📚 Documentation](README.md) · [🏠 Accueil](../README.md) · [❓ FAQ](faq.md) · [📖 Glossaire](glossaire.md)

</div>
