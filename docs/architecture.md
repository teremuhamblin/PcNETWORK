# 🏗️ Architecture recommandée

## 🏗️ Principe

Un seul routeur joue le rôle de passerelle Internet, serveur DHCP et point d'accès Wi-Fi. Un switch central relie les équipements filaires. Tous les PC sont dans le même sous-réseau privé, par exemple `192.168.10.0/24`.

```text
Internet ── Routeur 192.168.10.1 ── Switch ── PC / NAS / imprimante
                    │
                    └── Wi-Fi : portables, téléphones, invités
```

## ⚖️ Choix importants

- **Filaire d'abord** pour les PC fixes : débit stable, faible latence, pas d'interférences.
- **Un seul DHCP** sur le réseau : celui du routeur principal. Un second routeur doit être en mode point d'accès, sinon vous créez un double NAT et des partages compliqués.
- **Réservations DHCP** pour NAS, imprimante et serveur.
- **Wi-Fi invité** séparé du réseau principal.
- **VLAN** seulement si le matériel le permet et si vous voulez isoler objets connectés, caméras ou invités.

## Dimensionnement

Comptez le nombre de ports du switch : PC + NAS + imprimante + liaison routeur + 2 ports libres minimum. Pour 4 PC, un switch 8 ports suffit ; pour une maison câblée, 16 ports évitent de le remplacer trop vite.

Le Gigabit convient à la plupart des usages. Le 2,5 GbE vaut le coup si vous transférez souvent de gros fichiers vers un NAS rapide ou si plusieurs PC sauvegardent en même temps.

---

<div align="center">

[📚 Documentation](README.md) · [🏠 Accueil](../README.md) · [❓ FAQ](faq.md) · [📖 Glossaire](glossaire.md)

</div>
