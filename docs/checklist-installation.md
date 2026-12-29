# ✅ Checklist d'installation et inventaire du réseau

## 📋 1. Inventaire du réseau

### Équipements
| Équipement | Marque/modèle | Nom d'hôte | Adresse MAC | IP | VLAN | Emplacement | Garantie |
|---|---|---|---|---|---|---|---|
| Box/Modem | | | | | | | |
| Routeur/Pare-feu | | | | | | | |
| Switch | | | | | | | |
| Point d'accès | | | | | | | |
| NAS | | | | | | | |
| Imprimante | | | | | | | |
| PC / Mac | | | | | | | |

### Informations générales
| Élément | Valeur |
|---|---|
| Fournisseur d'accès / débit | |
| IP publique (fixe/dynamique, CGNAT ?) | |
| Plage DHCP | |
| Passerelle | |
| Serveurs DNS | |
| SSID et bandes | |
| Emplacement des sauvegardes | |

Ne stockez jamais les mots de passe dans ce document : utilisez un gestionnaire de mots de passe.

## 2. Checklist

### 🔌 Préparation
- [ ] Schéma du réseau dessiné (voir `schemas-reseau.md`)
- [ ] Plan d'adressage IP et VLAN défini
- [ ] Câbles Ethernet (Cat 5e minimum, Cat 6 recommandé) et matériel PoE prévus
- [ ] Inventaire rempli

### 🛡️ Routeur / pare-feu
- [ ] Firmware à jour
- [ ] Mot de passe admin changé
- [ ] DHCP configuré et réservations pour imprimante, NAS, serveurs
- [ ] DNS configurés
- [ ] Règles de pare-feu : refus par défaut entre VLAN
- [ ] WPS et UPnP désactivés

### 📶 Switch et Wi-Fi
- [ ] VLAN créés, trunks et ports access configurés
- [ ] VLAN de management séparé
- [ ] Ports inutilisés désactivés
- [ ] Canaux Wi-Fi choisis, WPA3 ou WPA2/WPA3, SSID invités isolé

### 🧩 Services
- [ ] NAS : utilisateurs, groupes, droits, SMB1 désactivé
- [ ] Imprimante : IP fixe, accessible depuis les postes
- [ ] VPN configuré (WireGuard ou Tailscale), aucun service interne exposé sur Internet

### 🛡️ Sauvegarde et sécurité
- [ ] Sauvegarde 3-2-1 en place et restauration testée
- [ ] Mises à jour automatiques activées
- [ ] Chiffrement des disques (BitLocker, FileVault, LUKS)
- [ ] Sauvegarde de la configuration du routeur, du switch et du NAS

### Validation
- [ ] `ping` passerelle, DNS et Internet
- [ ] Test de débit (`test-debit.sh` / `.ps1`)
- [ ] Isolation des VLAN vérifiée
- [ ] Inventaire et schémas à jour

---

<div align="center">

[📚 Documentation](README.md) · [🏠 Accueil](../README.md) · [❓ FAQ](faq.md) · [📖 Glossaire](glossaire.md)

</div>
