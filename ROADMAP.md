# Roadmap PcNETWORK

Feuille de route du projet **PcNETWORK**. Légende : `[x]` terminé, `[ ]` à faire.

## Phase 1 : Base du guide (terminée)

- [x] README principal : configuration recommandée en topologie en étoile
- [x] Matériel recommandé (routeur, switch, câbles, Wi-Fi, protection électrique)
- [x] Plan d'adressage IP `192.168.10.0/24` et réservations DHCP
- [x] Installation pas à pas
- [x] Partage de fichiers Windows et Linux
- [x] Section sécurité indispensable
- [x] Option avancée VLAN
- [x] Tests après installation et dépannage rapide
- [x] Licence

## Phase 2 : Documentation détaillée (`docs/`)

- [x] `docs/README.md` (sommaire du dossier)
- [x] `docs/architecture.md`
- [x] `docs/configuration-windows.md`
- [x] `docs/configuration-linux.md`
- [x] `docs/securite.md`
- [x] `docs/depannage.md`
- [x] Ajouter des schémas réseau (étoile, VLAN)
- [x] Relecture et vérification de tous les liens internes

## Phase 3 : Scripts de diagnostic (`scripts/`)

- [x] `scripts/README.md`
- [x] `diagnostic-windows.ps1` : IP, passerelle, DNS, Internet
- [x] `diagnostic-linux.sh` : même diagnostic pour Linux et macOS
- [ ] `test-debit.ps1` et `test-debit.sh` (iperf3)
- [ ] Détection d'une adresse `169.254.x.x`
- [ ] Contrôle de la vitesse négociée de la carte réseau
- [ ] Export du rapport en fichier texte
- [ ] Tests des scripts sur Windows 10/11, Debian/Ubuntu et macOS

## Phase 4 : Contenu avancé

- [ ] Guide de partage d'imprimante réseau
- [ ] Guide NAS (SMB, sauvegardes, droits)
- [ ] Guide VLAN détaillé (switch administrable, règles de pare-feu)
- [ ] Guide VPN : WireGuard et Tailscale
- [ ] Guide de sauvegarde 3-2-1
- [ ] Guide Wi-Fi : choix des canaux, point d'accès filaire, mesh
- [ ] Section macOS

## Phase 5 : Qualité et communauté

- [ ] `CONTRIBUTING.md`
- [ ] Modèles de tickets (issues) et de pull requests
- [ ] Vérification automatique des liens Markdown (CI)
- [ ] Analyse des scripts avec ShellCheck et PSScriptAnalyzer
- [ ] Version anglaise de la documentation
- [ ] Fichier `LICENSE` formel

## Idées futures

- [ ] Checklist imprimable d'installation
- [ ] Glossaire réseau (DHCP, DNS, SMB, VLAN, etc.)
- [ ] FAQ
- [ ] Guide pour un petit bureau (plus de 10 postes)
