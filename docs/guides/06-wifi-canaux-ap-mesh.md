# 📶 Guide Wi-Fi : canaux, point d'accès filaire, mesh

## 1. Bandes
| Bande | Portée | Débit | Remarques |
|---|---|---|---|
| 2,4 GHz | Longue | Faible | Congestionnée ; canaux 1, 6, 11 non chevauchants |
| 5 GHz | Moyenne | Élevé | Plus de canaux ; DFS sur certains |
| 6 GHz (Wi-Fi 6E/7) | Courte | Très élevé | Peu d'interférences, appareils compatibles requis |

## 📶 2. Choix des canaux
- **2,4 GHz** : largeur 20 MHz, canal 1, 6 ou 11 (en Europe aussi 1-13, mais rester sur 1/6/11).
- **5 GHz** : largeur 20/40 MHz en habitat dense, 80 MHz si peu de voisins. Canaux 36-48 (sans DFS) ; 52-140 (DFS, peuvent être libérés lors de détection radar).
- Analyser avec : WiFiman, Wi-Fi Analyzer, `iw dev wlan0 scan`, NetSpot.
- Utiliser des canaux différents pour des AP voisins ; réduire la puissance d'émission plutôt que la maximiser.
- Canal automatique OK pour un seul AP ; fixer manuellement avec plusieurs AP.

## 3. Points d'accès filaires (recommandé)
Plusieurs AP reliés en **Ethernet** à un switch valent mieux que du mesh sans fil.
1. Placer les AP au plafond, au centre des zones, loin des obstacles métalliques.
2. Alimenter en **PoE** (802.3af/at).
3. Même SSID et mot de passe, même sécurité, itinérance (802.11k/v/r).
4. Désactiver le DHCP sur les AP ; mode AP (pas routeur).
5. Un SSID par VLAN (LAN, IoT, Invités), trunk vers l'AP.
6. Plan de canaux d'exemple en 20 MHz : AP1 canaux 1/36, AP2 canaux 6/44, AP3 canaux 11/48. Avec des canaux 5 GHz de 40 ou 80 MHz, espacez davantage les points d'accès et évitez les canaux DFS si les coupures radar posent problème.

## 📶 4. Mesh
- À utiliser quand le câblage est impossible.
- **Backhaul filaire** si possible (Ethernet) ; sinon backhaul dédié tri-bande.
- Chaque saut sans fil réduit le débit (~50 %).
- Placer les nœuds à mi-chemin, avec bon signal (≥ -65 dBm) vers le nœud principal.
- Mettre à jour firmware ; éviter de mélanger les marques.

## 🛡️ 5. Sécurité
WPA3 (ou WPA2/WPA3 mixte), mot de passe long, WPS désactivé, SSID invité isolé (isolation client), admin sur VLAN de management.

## 6. Optimisation
- Séparer SSID 2,4 / 5 GHz seulement si des appareils posent problème.
- Désactiver les débits bas (1/2/5,5 Mbps) en 2,4 GHz.
- Pays de réglementation : France ; respecter la puissance autorisée.

## 🧪 7. Diagnostic
Mesurer avec iperf3 (`iperf3 -s` / `iperf3 -c IP`), vérifier RSSI, SNR (>25 dB), canal saturé, appareils anciens ralentissant la cellule.

---

<div align="center">

[⬅️ 🛟 Sauvegarde 3-2-1](05-sauvegarde-3-2-1.md) · [📚 Sommaire](../README.md) · [🏠 Accueil](../../README.md) · [🍎 macOS ➡️](07-section-macos.md)

</div>
