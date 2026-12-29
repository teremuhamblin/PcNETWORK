# 🏢 Guide pour un petit bureau (10 postes et plus)

## 🏗️ 1. Pourquoi changer d'échelle
Au-delà de 10 postes, le matériel grand public atteint ses limites : stabilité, sécurité, supervision, sauvegarde et responsabilités légales (données clients, RGPD).

## 🏗️ 2. Architecture recommandée
- Fibre professionnelle ou box pro avec IP fixe si besoin.
- Pare-feu/routeur dédié (pfSense, OPNsense, UniFi, MikroTik, Fortinet).
- Switch administrable PoE, 24 ports si possible, avec marge d'extension de 30 %.
- Points d'accès filaires PoE (un pour 15-25 appareils, selon la surface).
- NAS ou serveur de fichiers avec UPS.
- Baie ou coffret de brassage, panneau de brassage, câblage Cat6/Cat6A.

## 🧱 3. Segmentation proposée
| VLAN | Usage | Sous-réseau |
|---|---|---|
| 10 | Postes de travail | 192.168.10.0/24 |
| 20 | Imprimantes / IoT | 192.168.20.0/24 |
| 30 | Invités | 192.168.30.0/24 |
| 40 | Serveurs / NAS | 192.168.40.0/24 |
| 50 | Téléphonie VoIP | 192.168.50.0/24 |
| 99 | Management | 192.168.99.0/24 |

## 🧩 4. Services
- **DHCP** sur le pare-feu avec réservations pour imprimantes et serveurs.
- **DNS** local avec un domaine interne dédié (par exemple un sous-domaine de votre domaine réel). Évitez `.local`, réservé à mDNS/Bonjour, source de conflits.
- **Annuaire** (Active Directory, Entra ID, ou LDAP) pour centraliser les comptes dès 10 à 15 utilisateurs.
- **Partages** SMB par service, droits par groupes (voir guide NAS).
- **Imprimantes** : serveur d'impression ou impression directe avec adresses réservées en DHCP.

## 🛡️ 5. Sécurité
- Authentification multifacteur sur les comptes critiques et le VPN.
- VPN pour le télétravail ; aucun service exposé directement.
- Mises à jour centralisées, antivirus/EDR, chiffrement des postes.
- Comptes nominatifs, administrateur séparé, journaux conservés.
- Wi-Fi d'entreprise en WPA3-Enterprise (802.1X/RADIUS) si possible ; invités isolés.

## 🛟 6. Sauvegarde et continuité
- Règle 3-2-1 avec au moins une copie hors ligne ou immuable.
- Sauvegarde automatisée du serveur, des postes critiques et des configurations.
- Plan de reprise écrit (PRA) : qui, quoi, dans quel ordre, délai cible.
- UPS avec arrêt propre du NAS/serveur.

## ▶️ 7. Exploitation
- Supervision (Uptime Kuma, Zabbix, outils du constructeur).
- Inventaire à jour (voir la [checklist d'installation](../checklist-installation.md)).
- Documentation, schémas, sauvegarde des configurations.
- Procédures d'arrivée et de départ des employés.

## 🔌 8. Check-list de déploiement
- [ ] Besoins mesurés (postes, débit, surface, applications critiques)
- [ ] Matériel dimensionné avec marge
- [ ] Câblage et baie installés, étiquetés
- [ ] VLAN et règles de pare-feu configurés et testés
- [ ] Wi-Fi mesuré sur site, canaux planifiés
- [ ] Comptes, droits et MFA en place
- [ ] Sauvegarde et restauration testées
- [ ] Documentation remise au responsable

## 🧰 9. Budget indicatif
Le coût varie selon le matériel et la région. Prévoyez : pare-feu, switch PoE, points d'accès, NAS avec disques, UPS, câblage, et du temps d'installation. Demandez plusieurs devis.

---

<div align="center">

[⬅️ 🍎 macOS](07-section-macos.md) · [📚 Sommaire](../README.md) · [🏠 Accueil](../../README.md) · [FAQ ❓](../faq.md)

</div>
