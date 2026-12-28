# Scripts PcNETWORK

Ce dossier contient les scripts de diagnostic du projet **PcNETWORK**. Ils servent à vérifier rapidement qu'un PC est bien connecté au réseau local, qu'il joint la box et Internet, et que les partages sont accessibles. Ils complètent le [README principal](../README.md) et la [documentation](../docs/README.md).

## Contenu du dossier

Les noms ci-dessous sont proposés. Adaptez-les aux fichiers réellement présents dans votre dépôt.

| Script | Système | Rôle |
|---|---|---|
| `diagnostic-windows.ps1` | Windows (PowerShell) | Affiche la configuration IP, teste la passerelle, le DNS et Internet |
| `diagnostic-linux.sh` | Linux / macOS (bash) | Même diagnostic avec `ip`/`ifconfig` et `ping` |
| `test-debit.sh` | Linux / macOS | Mesure le débit entre deux PC avec `iperf3` |
| `test-debit.ps1` | Windows (PowerShell) | Même mesure de débit sous Windows |

## Ce que vérifient les scripts

1. L'adresse IP du PC est bien dans `192.168.10.x`, et non en `169.254.x.x` (signe d'un DHCP défaillant).
2. La passerelle `192.168.10.1` répond au `ping`.
3. Les DNS (`1.1.1.1`, `9.9.9.9` ou celui du routeur) résolvent un nom de domaine.
4. Les autres machines (`PC-BUREAU`, `NAS-MAISON`, etc.) répondent au `ping`.
5. La vitesse négociée de la carte réseau est cohérente (1 Gb/s ou 2,5 Gb/s, et non 100 Mb/s).

## Utilisation

### Windows (PowerShell)

```powershell
# Autoriser les scripts pour la session en cours uniquement
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

.\diagnostic-windows.ps1
```

### Linux / macOS (bash)

```bash
chmod +x diagnostic-linux.sh
./diagnostic-linux.sh
```

### Mesurer le débit avec iperf3

Sur le PC serveur :

```bash
iperf3 -s
```

Sur le PC client :

```bash
iperf3 -c 192.168.10.20
```

Valeurs attendues en filaire : environ 900 Mb/s en Gigabit et environ 2,3 Gb/s en 2,5 GbE. Un résultat nettement inférieur indique un câble ancien (Cat5), un port négocié en 100 Mb/s ou un équipement limitant.

## Interpréter les résultats

| Constat | Piste |
|---|---|
| Adresse `169.254.x.x` | Vérifier le câble, le port du switch et le DHCP du routeur |
| La passerelle ne répond pas | Mauvais sous-réseau ou câble défectueux |
| Internet OK, mais PC invisibles | Réseau défini en Privé, découverte activée, pare-feu |
| Débit faible | Câble, vitesse négociée, Wi-Fi saturé, disque lent |

Pour aller plus loin, consultez [depannage.md](../docs/depannage.md).

## Bonnes pratiques

- Lisez un script avant de l'exécuter.
- Les scripts ne font que des lectures et des tests. Ils ne modifient ni la configuration réseau, ni le pare-feu, ni les partages.
- Modifiez les adresses et noms de machines (`192.168.10.1`, `PC-BUREAU`, etc.) pour qu'ils correspondent à votre réseau.
- Lancez les tests depuis un PC en Ethernet pour obtenir des mesures fiables.

## Licence

Projet de documentation libre d'utilisation pour un usage personnel ou pédagogique.


