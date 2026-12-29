# 🧪 Tests des scripts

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
