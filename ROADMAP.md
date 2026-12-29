# 🗺️ Roadmap PcNETWORK

Feuille de route du projet **PcNETWORK**. Légende : `[x]` TERMINÉ, `[ ]` À FAIRE, `[-]` EN OPTION

## 📚 Phase 1 : Base du guide (terminée)

- [x] README principal : configuration recommandée en topologie en étoile
- [x] Matériel recommandé (routeur, switch, câbles, Wi-Fi, protection électrique)
- [x] Plan d'adressage IP `192.168.10.0/24` et réservations DHCP
- [x] Installation pas à pas
- [x] Partage de fichiers Windows et Linux
- [x] Section sécurité indispensable
- [x] Option avancée VLAN
- [x] Tests après installation et dépannage rapide
- [x] Licence

## 📚 Phase 2 : Documentation détaillée (`docs/`)

- [x] `docs/README.md` (sommaire du dossier)
- [x] `docs/architecture.md`
- [x] `docs/configuration-windows.md`
- [x] `docs/configuration-linux.md`
- [x] `docs/securite.md`
- [x] `docs/depannage.md`
- [x] Ajouter des schémas graphiques réseau (étoile, VLAN)
- [x] Relecture et vérification de tous les liens internes

## 🧪 Phase 3 : Scripts de diagnostic (`scripts/`)

- [x] `scripts/README.md`
- [x] `diagnostic-windows.ps1` : IP, passerelle, DNS, Internet
- [x] `diagnostic-linux.sh` : même diagnostic pour Linux et macOS
- [x] `test-debit.ps1` et `test-debit.sh` (iperf3)
- [x] Détection d'une adresse `169.254.x.x`
- [x] Contrôle de la vitesse négociée de la carte réseau
- [x] Export du rapport en fichier texte
- [x] Tests automatisés des scripts en CI : Ubuntu, Debian, macOS et Windows (voir `docs/tests-scripts.md`) ; validation manuelle Win 10/11 restante

## 🚀 Phase 4 : Contenu avancé

- [x] Guide de partage d'imprimante réseau
- [x] Guide NAS (SMB, sauvegardes, droits)
- [x] Guide VLAN détaillé (switch administrable, règles de pare-feu)
- [x] Guide VPN : WireGuard et Tailscale
- [x] Guide de sauvegarde 3-2-1
- [x] Guide Wi-Fi : choix des canaux, point d'accès filaire, mesh
- [x] Section macOS

## 🤝 Phase 5 : Qualité et communauté

- [x] `CONTRIBUTING.md`
- [x] Modèles de tickets (issues) et de pull requests
- [x] Vérification automatique des liens Markdown internes (CI)
- [x] Analyse des scripts avec ShellCheck et PSScriptAnalyzer (CI)
- [-] **Version anglaise de la documentation - EN OPTION**
- [x] Fichier `LICENSE` formel (MPL-2.0)

## 🚀 Phase 6 : Expérience et design 2026

- [x] Refonte visuelle : badges, émojis, Mermaid, alertes et navigation
- [x] `.github/SECURITY.md` et Dependabot (actions GitHub à jour automatiquement)
- [x] Interfaces routeur/NAS/switch/Wi-Fi illustrées (`docs/captures.md`, illustrations schématiques)
- [x] Version imprimable PDF du guide complet (`docs/guide-complet.pdf`, 43 pages) et HTML

## Idées futures

- [x] Checklist d'installation avec inventaire du réseau
- [x] Glossaire réseau (DHCP, DNS, SMB, VLAN, etc.)
- [x] FAQ
- [x] Guide pour un petit bureau (plus de 10 postes)
