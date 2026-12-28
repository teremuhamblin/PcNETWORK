#!/usr/bin/env bash
# PcNETWORK - Test de débit iperf3 (Linux / macOS).
# Usage : ./test-debit.sh server
#         ./test-debit.sh client 192.168.10.20 [durée_secondes]

MODE="$1"; SERVER="$2"; DURATION="${3:-10}"
REPORT_DIR="$(cd "$(dirname "$0")" && pwd)/rapports"

if ! command -v iperf3 >/dev/null 2>&1; then
  echo "iperf3 introuvable. Installation :"
  echo "  Debian/Ubuntu : sudo apt install iperf3"
  echo "  macOS         : brew install iperf3"
  exit 1
fi

case "$MODE" in
  server)
    echo "Serveur iperf3 en écoute (port 5201). Ctrl+C pour arrêter."
    exec iperf3 -s ;;
  client)
    [ -z "$SERVER" ] && { echo "Usage: $0 client <ip> [durée]"; exit 1; }
    mkdir -p "$REPORT_DIR"
    FILE="$REPORT_DIR/debit-$(uname -s | tr '[:upper:]' '[:lower:]')-$(date +%Y%m%d-%H%M%S).txt"
    iperf3 -c "$SERVER" -t "$DURATION" | tee "$FILE"
    BPS="$(iperf3 -c "$SERVER" -t 3 -f m 2>/dev/null | awk '/receiver/{print int($7)}' | tail -1)"
    if [ -n "$BPS" ]; then
      if   [ "$BPS" -ge 2000 ]; then V="2,5 GbE OK"
      elif [ "$BPS" -ge 800 ];  then V="Gigabit OK"
      elif [ "$BPS" -ge 90 ];   then V="Faible : lien probablement à 100 Mb/s ou Wi-Fi"
      else V="Très faible : vérifiez câble, port, Wi-Fi"; fi
      echo "" | tee -a "$FILE"
      echo "Débit mesuré : $BPS Mb/s -> $V" | tee -a "$FILE"
    fi
    echo "Rapport enregistré : $FILE" ;;
  *) echo "Usage: $0 server | client <ip> [durée]"; exit 1 ;;
esac
