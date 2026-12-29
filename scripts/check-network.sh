#!/usr/bin/env bash
# ═══════════════════════════════════════════════════════════════
#  PcNETWORK · Diagnostic rapide (Linux / macOS)
#  Passerelle, DNS et joignabilité — lecture seule, sans rapport.
# ═══════════════════════════════════════════════════════════════
# PcNETWORK - Diagnostic rapide Linux / macOS. Lecture seule, aucun rapport écrit.
# Usage : ./check-network.sh [passerelle]

set -u
GATEWAY="${1:-}"
FAIL=0
OS="$(uname -s)"

do_ping() {
  if [ "$OS" = "Darwin" ]; then ping -c 2 -t 3 "$1" >/dev/null 2>&1
  else ping -c 2 -W 2 "$1" >/dev/null 2>&1; fi
}

echo "=== Adresses IP ==="
if command -v ip >/dev/null 2>&1; then
  ip -brief address
elif command -v ifconfig >/dev/null 2>&1; then
  ifconfig | grep -E "inet |flags=" || true
else
  echo "[ECHEC] Ni ip ni ifconfig disponibles."
  FAIL=1
fi

echo
echo "=== Passerelle par défaut ==="
if [ -z "$GATEWAY" ]; then
  if command -v ip >/dev/null 2>&1; then
    GATEWAY="$(ip route 2>/dev/null | awk '/^default/ {print $3; exit}')"
  elif [ "$OS" = "Darwin" ]; then
    GATEWAY="$(route -n get default 2>/dev/null | awk '/gateway:/ {print $2}')"
  fi
fi

if [ -n "$GATEWAY" ]; then
  echo "Passerelle : $GATEWAY"
  if do_ping "$GATEWAY"; then echo "[OK]    La passerelle répond au ping."
  else echo "[ECHEC] La passerelle ne répond pas au ping."; FAIL=1; fi
else
  echo "[ECHEC] Aucune passerelle par défaut trouvée."
  FAIL=1
fi

echo
echo "=== Résolution DNS ==="
if command -v getent >/dev/null 2>&1; then
  getent hosts example.com >/dev/null 2>&1; R=$?
elif command -v dscacheutil >/dev/null 2>&1; then
  [ -n "$(dscacheutil -q host -a name example.com)" ]; R=$?
elif command -v nslookup >/dev/null 2>&1; then
  nslookup example.com >/dev/null 2>&1; R=$?
else
  R=1
fi
if [ "$R" -eq 0 ]; then echo "[OK]    Résolution DNS de example.com réussie."
else echo "[ECHEC] Résolution DNS de example.com impossible."; FAIL=1; fi

echo
echo "Diagnostic terminé."
exit "$FAIL"
