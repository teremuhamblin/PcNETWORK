# 🛡️ Politique de sécurité

## 📣 Signaler une faille

Si vous découvrez une faille dans un script ou une recommandation dangereuse dans ce guide, merci de **ne pas ouvrir d'issue publique**. Contactez le mainteneur en privé via son [profil GitHub](https://github.com/teremuhamblin), en décrivant :

- le fichier et la section concernés ;
- le risque concret (accès non autorisé, exposition de données, perte de fichiers…) ;
- un scénario de reproduction, sans données personnelles.

Vous recevrez un accusé de réception, puis une correction sera publiée dans le [CHANGELOG](CHANGELOG.md).

## 🎯 Périmètre

PcNETWORK documente la configuration de **son propre réseau local**. Les contributions visant à s'introduire dans un réseau tiers, l'espionner ou le perturber sont refusées, conformément au [code de conduite](.github/CODE_OF_CONDUCT.md).

## 🔑 Bonnes pratiques rappelées par le projet

- Ne jamais publier de mot de passe, de clé Wi-Fi, de clé SSH ou d'inventaire réseau rempli.
- Ne jamais exposer SMB, RDP ou l'administration d'un NAS directement sur Internet : passer par un VPN.
- Garder routeur, NAS et postes à jour, et tester ses sauvegardes.
