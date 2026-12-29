# 🔐 Guide VPN : WireGuard et Tailscale

## ⚖️ 1. Comparatif
| | WireGuard | Tailscale |
|---|---|---|
| Nature | Protocole VPN rapide, minimaliste | Réseau maillé basé sur WireGuard |
| Configuration | Manuelle (clés, IP) | Quasi automatique (SSO) |
| Port ouvert nécessaire | Oui (UDP 51820) | Non (traversée NAT) |
| Contrôle | Total, auto-hébergé | Plan de contrôle SaaS (Headscale en alternative) |
| Usage | Accès domicile, site à site | Accès rapide multi-appareils |

## 🔐 2. WireGuard : serveur Linux
```bash
sudo apt install wireguard
umask 077
wg genkey | tee server.key | wg pubkey > server.pub
```
`/etc/wireguard/wg0.conf` :
```ini
[Interface]
Address = 10.8.0.1/24
ListenPort = 51820
PrivateKey = <clé_privée_serveur>
PostUp = iptables -A FORWARD -i wg0 -j ACCEPT; iptables -t nat -A POSTROUTING -o eth0 -j MASQUERADE
PostDown = iptables -D FORWARD -i wg0 -j ACCEPT; iptables -t nat -D POSTROUTING -o eth0 -j MASQUERADE

[Peer]
PublicKey = <clé_publique_client>
AllowedIPs = 10.8.0.2/32
```
Activer le routage : `net.ipv4.ip_forward=1` dans un fichier de `/etc/sysctl.d/`, puis `sudo sysctl --system`. Remplacez `eth0` par le nom réel de l'interface vers Internet (`ip route`), et notez que les règles `iptables` ci-dessus peuvent devoir être adaptées si votre système utilise nftables.
```bash
sudo systemctl enable --now wg-quick@wg0
```

## 📱 3. Client
```ini
[Interface]
Address = 10.8.0.2/24
PrivateKey = <clé_privée_client>
DNS = 192.168.10.1

[Peer]
PublicKey = <clé_publique_serveur>
Endpoint = ton.domaine.tld:51820
AllowedIPs = 192.168.10.0/24, 10.8.0.0/24   # split tunnel
# 0.0.0.0/0 pour tout le trafic
PersistentKeepalive = 25
```
Box/routeur : rediriger UDP 51820 vers le serveur. Prévoir DNS dynamique si IP changeante. Attention au CGNAT (pas de redirection possible) : utiliser Tailscale.

## 🔐 4. Tailscale
1. Installer Tailscale depuis le paquet officiel de votre distribution ou le site de l'éditeur. Si vous utilisez le script d'installation officiel, téléchargez-le et relisez-le avant de l'exécuter plutôt que de le passer directement à un shell. Puis : `sudo tailscale up`.
2. Se connecter avec un compte (Google, Microsoft, GitHub…).
3. Chaque appareil reçoit une IP `100.x.y.z` et un nom MagicDNS.
4. **Subnet router** (accéder à tout le LAN) :
```bash
sudo tailscale up --advertise-routes=192.168.10.0/24
```
Puis approuver la route dans la console d'administration.
5. **Exit node** : `sudo tailscale up --advertise-exit-node` (et l'approuver).
6. ACL : restreindre qui accède à quoi dans la console.

## ✨ 5. Bonnes pratiques
- Ne jamais exposer SMB/RDP sur Internet : passer par le VPN.
- Clés privées jamais partagées ; un peer par appareil.
- Révoquer les appareils perdus.
- Pare-feu : n'autoriser le VPN que vers les VLAN nécessaires.

## 🧪 6. Dépannage
`sudo wg show`, `tailscale status`, `tailscale netcheck`. Vérifier MTU (1420 par défaut WireGuard), horloge, redirection de port.

---

<div align="center">

[⬅️ 🧱 VLAN](03-vlan-switch-pare-feu.md) · [📚 Sommaire](../README.md) · [🏠 Accueil](../../README.md) · [🛟 Sauvegarde 3-2-1 ➡️](05-sauvegarde-3-2-1.md)

</div>
