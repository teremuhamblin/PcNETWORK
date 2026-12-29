# 🛡️ Sécurité du réseau local

## Le minimum indispensable

- Mot de passe administrateur du routeur changé et unique.
- Firmware du routeur et du NAS à jour.
- Wi-Fi en WPA3 ou WPA2-AES, mot de passe long, WPS désactivé.
- Administration du routeur depuis Internet désactivée.
- Aucune redirection de port sans raison précise et temporaire.
- Pare-feu actif sur chaque PC, système et logiciels à jour.
- Comptes utilisateurs avec mots de passe ; pas de partage en écriture pour « Tout le monde ».

## Séparer les usages

- Wi-Fi invité pour les visiteurs.
- VLAN ou réseau séparé pour objets connectés et caméras si le matériel le permet.
- Le NAS ne doit être accessible qu'aux comptes qui en ont besoin.

## Accès depuis l'extérieur

Préférez un VPN : WireGuard sur le routeur ou un petit serveur, ou Tailscale pour une mise en place simple entre vos appareils. N'exposez jamais directement SMB, RDP ou l'interface d'administration du NAS sur Internet.

## 🛟 Sauvegardes

Règle 3-2-1 : trois copies des données importantes, sur deux supports différents, dont une hors du domicile ou dans le cloud. Testez une restauration de temps en temps : une sauvegarde non testée n'est qu'une hypothèse.

---

<div align="center">

[📚 Documentation](README.md) · [🏠 Accueil](../README.md) · [❓ FAQ](faq.md) · [📖 Glossaire](glossaire.md)

</div>
