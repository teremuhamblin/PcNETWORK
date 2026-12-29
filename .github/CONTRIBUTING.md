# 🤝 Contribuer à PcNETWORK

Merci de votre intérêt pour **PcNETWORK** ! Ce projet est un guide pratique pour relier plusieurs PC en réseau local de façon simple, rapide et sécurisée. Toutes les contributions sont les bienvenues : corrections, nouveaux guides, scripts, traductions, retours d'expérience.

## 📚 Sommaire

- [Types de contributions](#-types-de-contributions)
- [Avant de commencer](#avant-de-commencer)
- [Signaler un problème ou proposer une idée](#signaler-un-problème-ou-proposer-une-idée)
- [Proposer une modification](#proposer-une-modification)
- [Conventions de rédaction](#conventions-de-rédaction)
- [Conventions pour les scripts](#conventions-pour-les-scripts)
- [Messages de commit](#messages-de-commit)
- [Checklist avant pull request](#checklist-avant-pull-request)
- [Licence](#-licence)

## 🤝 Types de contributions

- Corriger une faute, un lien cassé ou une information inexacte
- Rédiger ou améliorer un fichier de `docs/`
- Ajouter ou améliorer un script de `scripts/`
- Tester les scripts sur un système et remplir `docs/tests-scripts.md`
- Ajouter un schéma réseau
- Traduire la documentation

Les chantiers prévus sont listés dans [ROADMAP.md](../ROADMAP.md).

## Avant de commencer

1. Lisez le [README](../README.md) et la [documentation](../docs/README.md).
2. Consultez les [issues](https://github.com/teremuhamblin/PcNETWORK/issues) existantes pour éviter les doublons.
3. Pour un changement important, ouvrez d'abord une issue afin d'en discuter.

## Signaler un problème ou proposer une idée

Ouvrez une [issue](https://github.com/teremuhamblin/PcNETWORK/issues/new) en précisant :

- Le fichier ou la section concernée
- Ce qui est incorrect, manquant ou à améliorer
- Pour un bug de script : le système (Windows 10/11, Debian/Ubuntu, macOS), la version de PowerShell ou de bash, la commande lancée et le message d'erreur
- Pour une proposition : le besoin et la solution envisagée

N'incluez jamais de mots de passe, de clés Wi-Fi, d'adresses IP publiques ou de clés SSH dans une issue ou un rapport.

## Proposer une modification

1. **Forkez** le dépôt, puis clonez votre fork :
   ```bash
   git clone https://github.com/<votre-compte>/PcNETWORK.git
   cd PcNETWORK
   ```
2. Créez une branche dédiée :
   ```bash
   git checkout -b docs/ajout-guide-nas
   ```
3. Faites vos modifications et testez-les.
4. Commitez, puis poussez :
   ```bash
   git push origin docs/ajout-guide-nas
   ```
5. Ouvrez une **pull request** vers la branche `main`, en décrivant le changement et l'issue liée (`Closes #12`).

Préfixes de branche conseillés : `docs/`, `script/`, `fix/`, `feat/`.

## Conventions de rédaction

- Rédigez en **français**, avec un ton clair et direct.
- Un fichier Markdown par thème, nommé en minuscules avec des tirets : `configuration-windows.md`.
- Utilisez des titres hiérarchisés (`##`, `###`) et des tableaux pour les comparaisons.
- Placez les commandes dans des blocs de code avec le langage (`powershell`, `bash`, `text`).
- Respectez le plan d'adressage de référence : `192.168.10.0/24`, routeur en `192.168.10.1`.
- Reprenez les noms de machines d'exemple : `PC-BUREAU`, `PC-SALON`, `PC-ATELIER`, `NAS-MAISON`.
- Donnez les commandes pour Windows (PowerShell) et pour Linux/macOS (bash) quand c'est pertinent.
- Privilégiez les bonnes pratiques de sécurité : jamais de SMB1, jamais de WEP, VPN plutôt que redirection de port.
- Vérifiez que les liens internes fonctionnent.

## Conventions pour les scripts

- **Lecture seule** : un script de diagnostic ne modifie ni la configuration réseau, ni le pare-feu, ni les partages ; il peut seulement écrire son rapport dans `scripts/rapports/`.
- Pas de mot de passe, de jeton ou d'identifiant écrit en dur.
- Valeurs par défaut cohérentes avec le plan d'adressage, modifiables par paramètre.
- Messages de sortie en français, avec les préfixes `[OK]`, `[WARN]` et `[ECHEC]`.
- Code de sortie `0` si tout va bien, différent de `0` en cas d'échec.
- Rapports enregistrés dans `scripts/rapports/` (ignoré par Git).
- Scripts `.sh` : compatibles Linux et macOS, vérifiés avec [ShellCheck](https://www.shellcheck.net/).
- Scripts `.ps1` : compatibles Windows 10/11, vérifiés avec PSScriptAnalyzer.
- Documentez toute nouvelle option dans `scripts/README.md`.

## Messages de commit

Format recommandé, inspiré de [Conventional Commits](https://www.conventionalcommits.org/fr/) :

```text
type(portée): description courte à l'impératif
```

| Type | Usage |
|---|---|
| `docs` | Documentation |
| `feat` | Nouvelle fonctionnalité ou nouveau script |
| `fix` | Correction |
| `test` | Tests et résultats de tests |
| `chore` | Maintenance |

Exemples :

```text
docs(windows): ajouter la configuration du partage SMB
fix(script): corriger la détection APIPA sous macOS
feat(scripts): ajouter l'export du rapport en texte
```

## Checklist avant pull request

- [ ] Ma branche est à jour avec `main`
- [ ] Mes modifications respectent les conventions ci-dessus
- [ ] Les liens internes fonctionnent
- [ ] Les scripts ont été testés sur au moins un système, indiqué dans la PR
- [ ] `docs/tests-scripts.md` est mis à jour si j'ai testé un script
- [ ] `CHANGELOG.md` est mis à jour dans la section `[Non publié]`
- [ ] `ROADMAP.md` est mis à jour si une tâche est terminée
- [ ] Je n'ai inclus aucune donnée personnelle ou secrète

## ⚖️ Licence

En contribuant, vous acceptez que votre contribution soit publiée sous la même licence que le projet : [Mozilla Public License 2.0](../LICENSE).
