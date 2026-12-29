# 🐧 Configuration Linux

## Vérifier le réseau

```bash
ip a
ip route
ping 192.168.10.1
```

L'interface doit avoir une adresse `192.168.10.x/24` et une route par défaut via `192.168.10.1`.

## 📂 Partager avec Windows : Samba

Installez Samba depuis les dépôts de votre distribution, créez un utilisateur Samba avec `smbpasswd`, puis déclarez un partage limité à un dossier précis dans `/etc/samba/smb.conf`. Redémarrez le service et autorisez SMB dans le pare-feu uniquement depuis le réseau local.

## 📂 Partager entre Linux

- **SFTP/SSH** : le plus simple et chiffré, idéal pour transférer des fichiers ponctuellement.
- **NFS** : adapté à un serveur de fichiers permanent, à réserver au réseau local de confiance.
- **Syncthing** : synchronisation automatique entre PC, sans serveur central.

## ✨ Bonnes pratiques

- Mises à jour automatiques de sécurité.
- Pare-feu actif, ports ouverts seulement pour les services utilisés.
- SSH par clé, pas de mot de passe root à distance.
- Nom de machine clair et unique sur le réseau.

---

<div align="center">

[📚 Documentation](README.md) · [🏠 Accueil](../README.md) · [❓ FAQ](faq.md) · [📖 Glossaire](glossaire.md)

</div>
