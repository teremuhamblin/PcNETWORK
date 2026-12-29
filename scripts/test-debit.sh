#!/usr/bin/env bash
# ═══════════════════════════════════════════════════════════════
#  PcNETWORK · Test de débit iperf3 (Linux / macOS)
#  Une mesure, un verdict : 100 Mb/s, Gigabit ou 2,5 GbE.
# ═══════════════════════════════════════════════════════════════
# PcNETWORK - Test de débit iperf3 (Linux / macOS).
# Usage : ./test-debit.sh server
#         ./test-debit.sh client 192.168.10.20 [durée_secondes]

MODE="${1:-}"
SERVER="${2:-}"
DURATION="${3:-10}"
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
    if [ -z "$SERVER" ]; then
      echo "Usage: $0 client <ip> [durée]" >&2
      exit 2
    fi
    case "$DURATION" in
      ''|*[!0-9]*)
        echo "Durée invalide : indiquez un nombre entier de secondes (1 à 300)." >&2
        exit 2 ;;
    esac
    if [ "$DURATION" -lt 1 ] || [ "$DURATION" -gt 300 ]; then
      echo "Durée invalide : indiquez un nombre entier de secondes (1 à 300)." >&2
      exit 2
    fi
    mkdir -p "$REPORT_DIR"
    FILE="$REPORT_DIR/debit-$(uname -s | tr '[:upper:]' '[:lower:]')-$(date +%Y%m%d-%H%M%S).txt"
    if ! OUT="$(iperf3 -c "$SERVER" -t "$DURATION" -f m 2>&1)"; then
      printf '%s\n' "$OUT" | tee "$FILE"
      echo "[ECHEC] Le test iperf3 a échoué (serveur lancé sur $SERVER ? pare-feu ?)." >&2
      exit 1
    fi
    printf '%s\n' "$OUT" | tee "$FILE"
    BPS="$(printf '%s\n' "$OUT" | awk '/receiver/ {print int($7)}' | tail -1)"
    if [ -n "$BPS" ]; then
      if   [ "$BPS" -ge 2000 ]; then V="2,5 GbE OK"
      elif [ "$BPS" -ge 800 ];  then V="Gigabit OK"
      elif [ "$BPS" -ge 90 ];   then V="Faible : lien probablement à 100 Mb/s ou Wi-Fi"
      else V="Très faible : vérifiez câble, port, Wi-Fi"; fi
      echo "" | tee -a "$FILE"
      echo "Débit mesuré : $BPS Mb/s -> $V" | tee -a "$FILE"
    fi
    echo "Rapport enregistré : $FILE" ;;
  *)
    echo "Usage: $0 server | client <ip> [durée]" >&2
    exit 2 ;;
esac
