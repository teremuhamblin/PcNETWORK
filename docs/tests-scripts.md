# 🧪 Tests des scripts

## 🤖 Tests automatisés (CI GitHub Actions)

Le workflow [`.github/workflows/tests-scripts.yml`](../.github/workflows/tests-scripts.yml) s'exécute à chaque push sur `main`, à chaque pull request et chaque lundi. Il valide les scripts sur quatre environnements :

| Environnement CI | Ce qui est testé |
|---|---|
| 🐧 Ubuntu (dernière version) | Syntaxe bash, `check-network.sh` en conditions réelles |
| 🌀 Debian (conteneur `debian:stable`) | Syntaxe bash, `check-network.sh` |
| 🍎 macOS (dernière version) | Syntaxe bash, `check-network.sh` |
| 🪟 Windows (dernière version) | Analyse syntaxique PowerShell des 3 scripts, `check-network.ps1` en conditions réelles |

> [!NOTE]
> Les runners GitHub Windows correspondent à Windows Server, très proche de Windows 11 pour PowerShell. Les cases **Win 10 / Win 11** du tableau manuel ci-dessous restent à valider sur de vraies machines, tout comme `test-debit` (iperf3), qui exige deux machines sur le même réseau.

## ✋ Tests manuels

Cochez chaque case après exécution sur la machine concernée.

| Test | Win 10 | Win 11 | Debian | Ubuntu | macOS |
|---|---|---|---|---|---|
| Diagnostic rapide (`check-network`) | [ ] | [ ] | [ ] | [ ] | [ ] |
| Diagnostic complet : IP, passerelle, DNS, Internet | [ ] | [ ] | [ ] | [ ] | [ ] |
| Détection d'une adresse `169.254.x.x` (câble débranché + DHCP coupé) | [ ] | [ ] | [ ] | [ ] | [ ] |
| Vitesse négociée affichée | [ ] | [ ] | [ ] | [ ] | [ ] |
| Ping d'une machine par nom | [ ] | [ ] | [ ] | [ ] | [ ] |
| Rapport `.txt` créé dans `scripts/rapports/` | [ ] | [ ] | [ ] | [ ] | [ ] |
| `test-debit` serveur + client (iperf3) | [ ] | [ ] | [ ] | [ ] | [ ] |

## ▶️ Commandes

```powershell
.\scripts\diagnostic-windows.ps1 -Hosts PC-BUREAU
.\scripts\test-debit.ps1 -Mode client -Server 192.168.10.20
```

```bash
chmod +x scripts/*.sh
./scripts/diagnostic-linux.sh PC-BUREAU
./scripts/test-debit.sh client 192.168.10.20
```

---

<div align="center">

[📚 Documentation](README.md) · [🏠 Accueil](../README.md) · [❓ FAQ](faq.md) · [📖 Glossaire](glossaire.md)

</div>
