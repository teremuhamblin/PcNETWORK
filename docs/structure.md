# 🗂️ Structure du dépôt PcNETWORK

> Document de référence de l'arborescence du dépôt : rôle de chaque dossier et fichier, conventions et chemins relatifs.
>
> 📦 **Version actuelle : v1.1.0** · 🗂️ **53 fichiers** · 🌐 Documentation en français · ⚖️ Licence MPL-2.0

## 🏗️ Vue d'ensemble

```text
PcNETWORK/
├── .github/
│   ├── ISSUE_TEMPLATE/
│   │   ├── bug_report.md
│   │   └── feature_request.md
│   ├── workflows/
│   │   ├── ci.yml
│   │   └── tests-scripts.yml
│   ├── CODE_OF_CONDUCT.md
│   ├── CONTRIBUTING.md
│   ├── dependabot.yml
│   ├── SECURITY.md
│   └── pull_request_template.md
├── assets/
│   ├── captures/
│   │   ├── interface-nas.svg
│   │   ├── interface-routeur.svg
│   │   ├── interface-switch-vlan.svg
│   │   └── interface-wifi.svg
│   ├── .gitkeep
│   ├── schema-etoile.png
│   └── schema-vlan.png
├── docs/
│   ├── guides/
│   │   ├── 01-partage-imprimante-reseau.md
│   │   ├── 02-nas-smb-sauvegardes-droits.md
│   │   ├── 03-vlan-switch-pare-feu.md
│   │   ├── 04-vpn-wireguard-tailscale.md
│   │   ├── 05-sauvegarde-3-2-1.md
│   │   ├── 06-wifi-canaux-ap-mesh.md
│   │   ├── 07-section-macos.md
│   │   └── 08-petit-bureau.md
│   ├── README.md
│   ├── architecture.md
│   ├── captures.md
│   ├── checklist-installation.md
│   ├── configuration-linux.md
│   ├── configuration-windows.md
│   ├── depannage.md
│   ├── faq.md
│   ├── glossaire.md
│   ├── guide-complet.html
│   ├── guide-complet.pdf
│   ├── schemas-reseau.md
│   ├── securite.md
│   ├── structure.md
│   └── tests-scripts.md
├── scripts/
│   ├── rapports/
│   │   └── .gitkeep
│   ├── README.md
│   ├── check-network.ps1
│   ├── check-network.sh
│   ├── diagnostic-linux.sh
│   ├── diagnostic-windows.ps1
│   ├── test-debit.ps1
│   └── test-debit.sh
├── .editorconfig
├── .gitattributes
├── .gitignore
├── CHANGELOG.md
├── LICENSE
├── README.md
└── ROADMAP.md
```

## 🏠 Racine du dépôt

| Fichier | Rôle |
|---|---|
| `README.md` | Présentation du projet, prérequis, démarrage rapide, liens vers `docs/`. |
| `CHANGELOG.md` | Historique des versions (format Keep a Changelog, versionnage SemVer). |
| `ROADMAP.md` | Évolutions prévues et priorités. |
| `LICENSE` | Licence d'utilisation et de redistribution. |
| `.gitignore` | Exclusions Git (rapports générés, fichiers temporaires, secrets). |
| `.editorconfig` | Style d'édition unifié : UTF-8, fins de ligne LF, indentation 2 espaces. |
| `.gitattributes` | Normalisation des fins de ligne et fichiers binaires (images). |

## 🤝 `.github/` : collaboration et automatisation

| Élément | Rôle |
|---|---|
| `ISSUE_TEMPLATE/bug_report.md` | Modèle de signalement de bug (environnement, étapes, résultat attendu). |
| `ISSUE_TEMPLATE/feature_request.md` | Modèle de demande d'évolution. |
| `workflows/ci.yml` | Intégration continue (GitHub Actions) : vérification des scripts et de la documentation. |
| `workflows/tests-scripts.yml` | Tests automatisés des scripts sur Ubuntu, Debian, macOS et Windows. |
| `CODE_OF_CONDUCT.md` | Règles de comportement de la communauté. |
| `CONTRIBUTING.md` | Procédure de contribution (branches, commits, relecture). |
| `pull_request_template.md` | Modèle de description de pull request. |
| `SECURITY.md` | Politique de sécurité et signalement privé des failles. |
| `dependabot.yml` | Mises à jour automatiques des actions GitHub. |

## 🎨 `assets/` : ressources visuelles

- `schema-etoile.png` : topologie en étoile (routeur, switch, postes, AP).
- `schema-vlan.png` : segmentation VLAN (10, 20, 30, 40, 99) et règles inter-VLAN.
- `captures/` : illustrations schématiques des interfaces routeur, NAS, switch et Wi-Fi (SVG).
- `.gitkeep` : conserve le dossier dans Git même s'il est vide.

## 📚 `docs/` : documentation

### Documents généraux

| Fichier | Contenu |
|---|---|
| `README.md` | Index de la documentation et ordre de lecture conseillé. |
| `architecture.md` | Architecture réseau cible, plan d'adressage, choix techniques. |
| `checklist-installation.md` | Liste de contrôle de mise en place, étape par étape. |
| `configuration-linux.md` | Configuration réseau des postes et serveurs Linux. |
| `configuration-windows.md` | Configuration réseau des postes Windows. |
| `depannage.md` | Diagnostic des pannes courantes et solutions. |
| `schemas-reseau.md` | Page regroupant les schémas (étoile, VLAN). |
| `securite.md` | Bonnes pratiques : pare-feu, VPN, mises à jour, mots de passe. |
| `tests-scripts.md` | Mode d'emploi des scripts de test et de diagnostic. |
| `faq.md` | Questions fréquentes. |
| `glossaire.md` | Vocabulaire réseau expliqué. |
| `structure.md` | Ce document : arborescence et conventions. |
| `captures.md` | Interfaces routeur, NAS, switch et Wi-Fi illustrées. |
| `guide-complet.pdf` / `.html` | Guide complet imprimable (43 pages). |

### 📚 `docs/guides/` : guides thématiques

| N° | Guide | Thème |
|---|---|---|
| 01 | `01-partage-imprimante-reseau.md` | Impression en réseau |
| 02 | `02-nas-smb-sauvegardes-droits.md` | NAS, SMB, droits |
| 03 | `03-vlan-switch-pare-feu.md` | VLAN, switch administrable, pare-feu |
| 04 | `04-vpn-wireguard-tailscale.md` | Accès distant WireGuard et Tailscale |
| 05 | `05-sauvegarde-3-2-1.md` | Stratégie de sauvegarde |
| 06 | `06-wifi-canaux-ap-mesh.md` | Wi-Fi, canaux, AP, mesh |
| 07 | `07-section-macos.md` | Spécificités macOS |
| 08 | `08-petit-bureau.md` | Petit bureau, 10 postes et plus |

## 🧪 `scripts/` : outils de test et diagnostic

| Script | Plateforme | Fonction |
|---|---|---|
| `check-network.sh` | Linux/macOS | Contrôle rapide : passerelle, DNS, Internet. |
| `check-network.ps1` | Windows | Équivalent PowerShell. |
| `diagnostic-linux.sh` | Linux | Collecte détaillée (interfaces, routes, DNS, ports). |
| `diagnostic-windows.ps1` | Windows | Collecte détaillée équivalente. |
| `test-debit.sh` | Linux/macOS | Mesure du débit (ex. iperf3). |
| `test-debit.ps1` | Windows | Mesure du débit. |
| `README.md` | Tous | Utilisation, droits d'exécution, exemples. |
| `rapports/` | Tous | Sortie des rapports générés (seul `.gitkeep` est versionné). |

Droits d'exécution sous Linux/macOS : `chmod +x scripts/*.sh`.
Sous Windows, si nécessaire : `Set-ExecutionPolicy -Scope Process Bypass`.

## 🖼️ Chemins relatifs des images

| Depuis | Chemin vers une image |
|---|---|
| `README.md` (racine) | `assets/schema-vlan.png` |
| `docs/*.md` | `../assets/schema-vlan.png` |
| `docs/guides/*.md` | `../../assets/schema-vlan.png` |

✅ `docs/schemas-reseau.md` utilise bien `../assets/...` pour référencer les images.

## 📐 Conventions

- **Nommage** : minuscules, tirets, sans accents ni espaces ; guides préfixés `NN-`.
- **Langue** : documentation en français ; commentaires de scripts concis.
- **Commits** : messages clairs, par exemple `docs: ajout guide VLAN`, `fix: script check-network`.
- **Rapports** : ne jamais versionner de rapports contenant IP, noms d'hôtes ou identifiants ; ajouter `scripts/rapports/*` à `.gitignore` avec l'exception `!scripts/rapports/.gitkeep`.
- **Dossiers vides** : conservés via `.gitkeep`.
- **Versions** : [SemVer](https://semver.org/lang/fr/) — chaque version publiée a son tag, sa release GitHub, son milestone et son entrée dans `CHANGELOG.md` (ex. **v1.1.0**).
- **CI** : chaque push sur `main` vérifie les liens Markdown internes, ShellCheck et PSScriptAnalyzer.

## ➕ Ajouter un contenu

1. Nouveau guide : créer `docs/guides/NN-sujet.md`, puis l'ajouter à `docs/README.md`.
2. Nouveau schéma : placer l'image dans `assets/` et la référencer dans `docs/schemas-reseau.md`.
3. Nouveau script : ajouter les deux versions (`.sh` et `.ps1`) dans `scripts/`, puis documenter dans `scripts/README.md` et `docs/tests-scripts.md`.
4. Consigner le changement dans `CHANGELOG.md`.
5. Mettre à jour ce document (`docs/structure.md`) si l'arborescence change.

---

<div align="center">

[📚 Documentation](README.md) · [🏠 Accueil](../README.md) · [❓ FAQ](faq.md) · [📖 Glossaire](glossaire.md)

</div>
