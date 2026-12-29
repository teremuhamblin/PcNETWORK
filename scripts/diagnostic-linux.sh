#!/usr/bin/env bash
# ═══════════════════════════════════════════════════════════════
#  PcNETWORK · Diagnostic complet (Linux / macOS)
#  IP, vitesse négociée, passerelle, DNS, Internet + rapport texte.
# ═══════════════════════════════════════════════════════════════
# PcNETWORK - Diagnostic réseau Linux et macOS. Ne modifie pas la configuration ; écrit seulement son rapport dans rapports/.
# Usage : ./diagnostic-linux.sh [-g passerelle] [-r dossier] [machine1 machine2 ...]

GATEWAY=""
DNS_TEST="example.com"
INTERNET_IP="1.1.1.1"
REPORT_DIR="$(cd "$(dirname "$0")" && pwd)/rapports"

while getopts "g:r:h" opt; do
  case $opt in
    g) GATEWAY="$OPTARG" ;;
    r) REPORT_DIR="$OPTARG" ;;
    h) echo "Usage: $0 [-g passerelle] [-r dossier] [machines...]"; exit 0 ;;
    *) exit 2 ;;
  esac
done
shift $((OPTIND - 1))
HOSTS=("$@")

OS="$(uname -s)"
mkdir -p "$REPORT_DIR"
REPORT="$REPORT_DIR/diagnostic-$(echo "$OS" | tr '[:upper:]' '[:lower:]')-$(date +%Y%m%d-%H%M%S).txt"
FAIL=0; WARN=0

say()   { echo "$1" | tee -a "$REPORT"; }
ok()    { say "[OK]    $1"; }
warn()  { WARN=$((WARN+1)); say "[WARN]  $1"; }
ko()    { FAIL=$((FAIL+1)); say "[ECHEC] $1"; }
title() { say ""; say "=== $1 ==="; }

do_ping() {
  if [ "$OS" = "Darwin" ]; then ping -c 2 -t 3 "$1" >/dev/null 2>&1
  else ping -c 2 -W 2 "$1" >/dev/null 2>&1; fi
}

: > "$REPORT"
say "PcNETWORK - Diagnostic $OS"
say "Date : $(date '+%Y-%m-%d %H:%M:%S')"
say "Machine : $(hostname)"
say "Système : $(uname -srm)"

title "1. Adresses IP"
if [ "$OS" = "Darwin" ]; then
  IPS="$(ifconfig | awk '/^[a-z0-9]+:/{i=$1} /inet /&&$2!="127.0.0.1"{print i" "$2}' | tr -d ':')"
else
  IPS="$(ip -4 -o addr show scope global 2>/dev/null | awk '{split($4,a,"/"); print $2" "a[1]}')"
fi
[ -z "$IPS" ] && ko "Aucune adresse IPv4 trouvée"
while read -r IFACE ADDR; do
  [ -z "$ADDR" ] && continue
  case "$ADDR" in
    169.254.*) ko "$ADDR sur $IFACE : adresse APIPA, DHCP défaillant (câble, port du switch, DHCP du routeur)" ;;
    192.168.10.*) ok "$ADDR sur $IFACE (réseau PcNETWORK)" ;;
    *) warn "$ADDR sur $IFACE : hors du plan 192.168.10.x" ;;
  esac
done <<< "$IPS"

title "2. Vitesse négociée"
if [ "$OS" = "Darwin" ]; then
  while read -r IFACE; do
    MEDIA="$(ifconfig "$IFACE" 2>/dev/null | awk '/media:/{$1="";print}')"
    STATUS="$(ifconfig "$IFACE" 2>/dev/null | awk '/status:/{print $2}')"
    [ "$STATUS" = "active" ] || continue
    case "$MEDIA" in
      *10baseT*|*"100baseTX"*) warn "$IFACE :$MEDIA : vitesse faible" ;;
      *) ok "$IFACE :$MEDIA" ;;
    esac
  done < <(networksetup -listallhardwareports | awk '/Device:/{print $2}')
else
  for IFACE_PATH in /sys/class/net/*; do
    IFACE="$(basename "$IFACE_PATH")"
    [ "$IFACE" = "lo" ] && continue
    [ "$(cat "$IFACE_PATH/operstate" 2>/dev/null)" = "up" ] || continue
    if [ -d "$IFACE_PATH/wireless" ]; then ok "$IFACE : Wi-Fi"; continue; fi
    SPEED="$(cat "$IFACE_PATH/speed" 2>/dev/null)"
    if [ -n "$SPEED" ] && [ "$SPEED" -gt 0 ] 2>/dev/null; then
      if [ "$SPEED" -le 100 ]; then warn "$IFACE : $SPEED Mb/s (câble Cat5 ou port 100 Mb/s ?)"
      else ok "$IFACE : $SPEED Mb/s"; fi
    else
      say "[INFO]  $IFACE : vitesse non disponible"
    fi
  done
fi

title "3. Passerelle"
if [ "$OS" = "Darwin" ]; then DETECTED="$(route -n get default 2>/dev/null | awk '/gateway/{print $2}')"
else DETECTED="$(ip route 2>/dev/null | awk '/^default/{print $3; exit}')"; fi
say "Passerelle détectée : ${DETECTED:-aucune}"
[ -z "$GATEWAY" ] && GATEWAY="${DETECTED:-192.168.10.1}"
if do_ping "$GATEWAY"; then ok "Passerelle $GATEWAY répond au ping"
else ko "Passerelle $GATEWAY injoignable (mauvais sous-réseau ou câble défectueux)"; fi

title "4. DNS"
if [ "$OS" = "Darwin" ]; then say "Serveurs DNS : $(scutil --dns | awk '/nameserver\[/{print $3}' | sort -u | tr '\n' ' ')"
else say "Serveurs DNS : $(awk '/^nameserver/{print $2}' /etc/resolv.conf 2>/dev/null | tr '\n' ' ')"; fi
if command -v getent >/dev/null 2>&1; then getent hosts "$DNS_TEST" >/dev/null 2>&1; R=$?
elif command -v dscacheutil >/dev/null 2>&1; then [ -n "$(dscacheutil -q host -a name "$DNS_TEST")" ]; R=$?
else nslookup "$DNS_TEST" >/dev/null 2>&1; R=$?; fi
if [ "$R" -eq 0 ]; then ok "Résolution DNS de $DNS_TEST réussie"; else ko "Résolution DNS de $DNS_TEST impossible"; fi

title "5. Internet"
if do_ping "$INTERNET_IP"; then ok "Internet joignable ($INTERNET_IP)"; else ko "Internet injoignable ($INTERNET_IP)"; fi

if [ ${#HOSTS[@]} -gt 0 ]; then
  title "6. Machines du réseau"
  for H in "${HOSTS[@]}"; do
        if do_ping "$H"; then ok "$H répond"; else ko "$H injoignable (découverte ? pare-feu ? même sous-réseau ?)"; fi
  done
fi

title "Résumé"
say "Échecs : $FAIL | Avertissements : $WARN"
echo; echo "Rapport enregistré : $REPORT"
[ $FAIL -eq 0 ]
