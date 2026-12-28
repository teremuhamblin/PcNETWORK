#!/usr/bin/env bash
# PcNETWORK - diagnostic reseau Linux / macOS
set -u

echo "=== Adresses IP ==="
if command -v ip >/dev/null 2>&1; then
  ip -brief address
else
  ifconfig | grep -E "inet |flags="
fi

echo
echo "=== Passerelle par defaut ==="
if command -v ip >/dev/null 2>&1; then
  gateway="$(ip route | awk '/^default/ {print $3; exit}')"
else
  gateway="$(route -n get default 2>/dev/null | awk '/gateway:/ {print $2}')"
fi

if [ -n "${gateway:-}" ]; then
  echo "Passerelle : $gateway"
  ping -c 4 "$gateway"
else
  echo "Aucune passerelle par defaut trouvee."
fi

echo
echo "=== Resolution DNS ==="
ping -c 2 example.com || true

echo
echo "Diagnostic termine."
