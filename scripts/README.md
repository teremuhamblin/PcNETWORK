# 🛠️ Scripts PcNETWORK

Ce dossier contient les scripts de diagnostic du projet **PcNETWORK**. Ils vérifient qu'un PC est bien connecté au réseau local, qu'il joint la passerelle et Internet, et que les autres machines répondent. Ils complètent le [README principal](../README.md) et la [documentation](../docs/README.md).

## Contenu du dossier

| Script | Système | Rôle |
|---|---|---|
| `check-network.ps1` | Windows (PowerShell) | Diagnostic rapide : configuration IP, passerelle, DNS |
| `check-network.sh` | Linux / macOS (bash) | Même diagnostic rapide |
| `diagnostic-windows.ps1` | Windows (PowerShell) | Diagnostic complet avec rapport texte dans `rapports/` |
| `diagnostic-linux.sh` | Linux / macOS (bash) | Diagnostic complet avec rapport texte dans `rapports/` |
| `test-debit.ps1` | Windows (PowerShell) | Mesure du débit entre deux PC avec `iperf3` |
| `test-debit.sh` | Linux / macOS (bash) | Même mesure de débit |

Les scripts ne modifient ni la configuration réseau, ni le pare-feu, ni les partages. Les diagnostics complets et les tests de débit écrivent uniquement leur rapport dans `scripts/rapports/`, ignoré par Git.

## 🧪 Ce que vérifient les diagnostics complets

1. L'adresse IP du PC, avec détection d'une adresse `169.254.x.x` (APIPA, signe d'un DHCP défaillant) et avertissement si elle sort du plan `192.168.10.x`.
2. La vitesse négociée de la carte réseau (avertissement à 100 Mb/s ou moins en filaire).
3. La passerelle, détectée automatiquement ou imposée par paramètre.
4. La résolution DNS et la joignabilité d'Internet.
5. Les machines nommées en paramètre, si vous en indiquez.

Code de sortie : `0` si aucun échec, `1` si au moins un test échoue, `2` en cas d'usage incorrect.

## ▶️ Utilisation

### 🪟 Windows (PowerShell)

```powershell
# Autoriser les scripts pour la session en cours uniquement
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

.\check-network.ps1
.\diagnostic-windows.ps1 -Hosts PC-BUREAU,NAS-MAISON
.\test-debit.ps1 -Mode server
.\test-debit.ps1 -Mode client -Server 192.168.10.20
```

### 🐧 Linux / macOS (bash)

```bash
chmod +x check-network.sh diagnostic-linux.sh test-debit.sh
./check-network.sh
./diagnostic-linux.sh PC-BUREAU NAS-MAISON
./test-debit.sh server
./test-debit.sh client 192.168.10.20
```

### Mesurer le débit avec iperf3

Lancez le mode serveur sur un PC, puis le mode client sur l'autre. Une seule mesure est effectuée, puis interprétée. Valeurs attendues en filaire : environ 900 Mb/s en Gigabit et environ 2,3 Gb/s en 2,5 GbE. Un résultat nettement inférieur indique un câble ancien (Cat5), un port négocié en 100 Mb/s ou un équipement limitant.

## 📊 Interpréter les résultats

| Constat | Piste |
|---|---|
| Adresse `169.254.x.x` | Vérifier le câble, le port du switch et le DHCP du routeur |
| La passerelle ne répond pas | Mauvais sous-réseau ou câble défectueux |
| Internet OK, mais PC invisibles | Réseau défini en Privé, découverte activée, pare-feu |
| Débit faible | Câble, vitesse négociée, Wi-Fi saturé, disque lent |

Pour aller plus loin, consultez [depannage.md](../docs/depannage.md) et le [tableau de tests](../docs/tests-scripts.md).

## ✨ Bonnes pratiques

- Lisez un script avant de l'exécuter.
- Adaptez les adresses et noms de machines à votre réseau grâce aux paramètres prévus.
- Lancez les tests depuis un PC en Ethernet pour obtenir des mesures fiables.
- Ne publiez pas un rapport sans le relire : il contient le nom de la machine et ses adresses locales.

## ⚖️ Licence

Ce projet est publié sous licence [Mozilla Public License 2.0](../LICENSE).
