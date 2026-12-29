# ❓ FAQ

## Général
**Par où commencer ?**
Remplissez l'inventaire de la [checklist d'installation](checklist-installation.md), regardez les [schémas réseau](schemas-reseau.md), puis suivez les guides dans l'ordre.

**Ai-je besoin de VLAN à la maison ?**
Pas obligatoirement. Ils sont utiles pour isoler les objets connectés et les invités, et nécessitent un switch administrable et un routeur compatible.

## 🖨️ Imprimante
**Mon imprimante n'est pas trouvée.**
Vérifiez qu'elle est sur le même sous-réseau, qu'elle a une adresse stable (réservation DHCP), et que mDNS ou les ports 631/9100 sont autorisés entre VLAN.

## 📂 NAS
**Un RAID suffit-il comme sauvegarde ?**
Non : il protège d'une panne de disque, pas d'une suppression, d'un ransomware ou d'un incendie.

**Puis-je exposer mon NAS sur Internet ?**
Déconseillé. Utilisez un VPN.

## 🔐 VPN
**WireGuard ou Tailscale ?**
Tailscale est plus simple et fonctionne derrière un CGNAT. WireGuard offre un contrôle total mais demande une redirection de port UDP.

**Le VPN se connecte mais je n'accède pas au réseau local.**
Vérifiez `AllowedIPs`, le routage IP, les règles de pare-feu et l'approbation du subnet router.

## 📶 Wi-Fi
**Quel canal choisir ?**
En 2,4 GHz : 1, 6 ou 11 en 20 MHz. En 5 GHz : canaux sans DFS (36-48) pour plus de stabilité.

**Mesh ou point d'accès filaire ?**
Les points d'accès filaires sont préférables. Le mesh est un recours quand le câblage est impossible.

## 🛟 Sauvegarde
**À quelle fréquence tester la restauration ?**
Au moins une fois par trimestre.

## 🧪 Dépannage
**Pas d'Internet.**
Testez dans l'ordre : `ping` de la passerelle, `ping 1.1.1.1`, `ping` d'un nom de domaine. Cela distingue un problème local, de routage ou de DNS. Utilisez ensuite les [scripts de diagnostic](../scripts/README.md) (`check-network.sh` ou `check-network.ps1`).

**Réseau lent.**
Mesurez avec `test-debit` (voir [scripts](../scripts/README.md)), vérifiez le câble, le canal Wi-Fi et la charge sur le NAS.

---

<div align="center">

[📚 Documentation](README.md) · [🏠 Accueil](../README.md) · [❓ FAQ](faq.md) · [📖 Glossaire](glossaire.md)

</div>
