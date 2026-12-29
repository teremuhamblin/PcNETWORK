# 🪟 Configuration Windows

## Réseau privé

Paramètres → Réseau et Internet → Ethernet ou Wi-Fi → type de profil réseau : **Privé**. Sur un réseau public, Windows bloque la découverte et les partages, ce qui est normal hors de chez vous.

## Adresse IP automatique

Laissez IPv4 en automatique (DHCP). Vérifiez avec :

```powershell
ipconfig /all
```

Vous devez voir une adresse du type `192.168.10.x`, une passerelle `192.168.10.1` et un serveur DHCP.

## 📂 Partager un dossier

1. Créez un dossier dédié, par exemple `C:\Partage`.
2. Clic droit → Propriétés → Partage → Partage avancé.
3. Cochez « Partager ce dossier » et choisissez un nom simple, sans espaces si possible.
4. Autorisations : ajoutez le compte de la personne, en lecture ou lecture/écriture selon le besoin.
5. Vérifiez aussi l'onglet Sécurité : les droits effectifs sont l'intersection des droits de partage et des droits du dossier.

Évitez le partage « Tout le monde » en écriture. N'activez pas SMB1.

## 📂 Accéder à un partage

Dans l'Explorateur de fichiers :

```text
\\NOM-DU-PC\Partage
\\192.168.10.20\Partage
```

Vous pouvez ensuite connecter un lecteur réseau pour retrouver le dossier facilement.

---

<div align="center">

[📚 Documentation](README.md) · [🏠 Accueil](../README.md) · [❓ FAQ](faq.md) · [📖 Glossaire](glossaire.md)

</div>
