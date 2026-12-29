# 🩺 Dépannage

## ▶️ Méthode

Procédez dans l'ordre, du physique vers le logiciel :

1. Câbles branchés, voyants du switch et de la carte réseau allumés.
2. Adresse IP reçue dans le bon sous-réseau (`192.168.10.x`).
3. Ping de la passerelle `192.168.10.1`.
4. Ping d'un autre PC par son adresse IP.
5. Ping par son nom, pour tester la résolution de noms.
6. Test du partage ou du service concerné.

## Cas fréquents

- **Adresse `169.254.x.x`** : le PC n'a pas reçu d'adresse DHCP. Vérifiez câble, switch et routeur.
- **Ping IP OK, nom introuvable** : utilisez l'adresse IP ou la réservation DHCP ; vérifiez le DNS local du routeur.
- **Partage visible mais accès refusé** : compte, mot de passe, droits de partage et droits du dossier.
- **Débit bloqué vers 100 Mb/s** : câble ou port ancien ; vérifiez la vitesse négociée dans les propriétés de la carte.
- **Wi-Fi lent loin du routeur** : ajoutez un point d'accès relié par câble plutôt qu'un répéteur sans fil.
- **Deux routeurs en cascade** : passez le second en mode point d'accès pour éviter le double NAT.

## Mesurer le débit local

Avec `iperf3`, lancez `iperf3 -s` sur un PC, puis `iperf3 -c ADRESSE-DU-PC` sur l'autre. Cela mesure le réseau seul, sans l'influence d'Internet ni du disque.

---

<div align="center">

[📚 Documentation](README.md) · [🏠 Accueil](../README.md) · [❓ FAQ](faq.md) · [📖 Glossaire](glossaire.md)

</div>
