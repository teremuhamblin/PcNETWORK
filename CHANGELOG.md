# 📝 Changelog

Toutes les modifications notables de **PcNETWORK** sont documentées ici.
Format inspiré de [Keep a Changelog](https://keepachangelog.com/fr/1.1.0/), versionnage [SemVer](https://semver.org/lang/fr/).

## [Non publié]

### Ajouté

- `docs/captures.md` : interfaces routeur, NAS, switch VLAN et Wi-Fi illustrées (schémas SVG dans `assets/captures/`).
- Guide complet imprimable : `docs/guide-complet.pdf` (43 pages) et `docs/guide-complet.html`.
- Workflow `tests-scripts.yml` : tests automatisés des scripts sur Ubuntu, Debian et Windows (macOS retiré : runners lents).

## [1.1.0] - 2026-12-29

### ✨ Amélioré

- Refonte visuelle 2026 de tout le dépôt : badges, émojis, tableaux, diagramme Mermaid, alertes GitHub et navigation entre guides.
- README vitrine avec schéma, grille de documentation et démarrage rapide.
- `docs/structure.md` mise à jour : arborescence complète et conventions de version.

### Corrigé

- Chemins d'images cassés dans `docs/schemas-reseau.md`.
- `actions/checkout` passé en v7 (Node.js 24) dans la CI.

- Licence harmonisée avec le fichier `LICENSE` (Mozilla Public License 2.0).
- Liens internes de `CONTRIBUTING.md`, des sommaires et de la documentation.
- Plans VLAN et exemples d'adresses IP harmonisés sur `192.168.10.0/24`.
- `ROADMAP.md` alignée sur l'état réel du dépôt.
- Scripts de diagnostic et de test de débit fiabilisés : paramètres validés, codes de sortie, un seul test iperf3 par mesure et messages accentués.

### Ajouté

- Checklist d'installation avec inventaire du réseau.
- Modèles d'issues et de pull request.
- Intégration continue : vérification des liens Markdown internes, ShellCheck et PSScriptAnalyzer.
- `.github/SECURITY.md`, Dependabot pour les actions GitHub, `.editorconfig` et `.gitattributes`.

## [1.0.0] - 2026-12-29
### Ajouté

- README principal avec la configuration recommandée en topologie en étoile.
- Matériel recommandé et plan d'adressage IP `192.168.10.0/24`.
- Installation pas à pas, partage de fichiers Windows et Linux.
- Sécurité, option VLAN, tests après installation et dépannage rapide.
- Documentation détaillée dans `docs/` et guides thématiques.
- Scripts de diagnostic et de test de débit dans `scripts/`.
- `ROADMAP.md`, `CHANGELOG.md`, `CONTRIBUTING.md`, code de conduite et licence MPL-2.0.
