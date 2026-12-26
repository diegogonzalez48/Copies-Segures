#!/bin/bash
# srv01: deixa a punt la còpia de cada nit. Necessita tls.crt de copies01 i els dos secrets d'alta.sh.
# Ús: sudo ./installa.sh /camí/tls.crt
set -euo pipefail
CERT=$(realpath "${1:?"Ús: installa.sh tls.crt"}")
cd "$(dirname "$0")"
SERVIDOR=${SERVIDOR:-copies01.empresa.lab}
EQUIP=${EQUIP:-$(hostname -s)}
[ "$(id -u)" -eq 0 ] || { echo "Cal sudo" >&2; exit 1; }
command -v restic >/dev/null || ../installa-restic.sh
[ -n "${XARXA:-}" ] || read -rsp "Contrasenya de xarxa: " XARXA; echo
[ -n "${CLAU:-}" ] || read -rsp "Clau del repositori: " CLAU; echo

umask 077
install -d -m 700 /etc/copies
[ "$CERT" = /etc/copies/tls.crt ] || install -m 644 "$CERT" /etc/copies/tls.crt
printf '%s\n' "$CLAU" > /etc/copies/clau
cat > /etc/copies/client.env <<FI
RESTIC_REPOSITORY=rest:https://$SERVIDOR:8000/$EQUIP
RESTIC_REST_USERNAME=$EQUIP
RESTIC_REST_PASSWORD=$XARXA
RESTIC_PASSWORD_FILE=/etc/copies/clau
RESTIC_CACERT=/etc/copies/tls.crt
RESTIC_CACHE_DIR=/var/cache/restic
FI
[ -d /etc/copies/que.d ] || cp -r que.d /etc/copies/
[ -e /etc/copies/bases.txt ] || install -m 600 bases.txt /etc/copies/bases.txt
install -m 755 copia.sh /usr/local/sbin/copia.sh
install -m 755 copies /usr/local/sbin/copies
install -m 644 copia.service copia.timer /etc/systemd/system/
copies snapshots >/dev/null || { echo "No s'ha pogut connectar amb $SERVIDOR: revisa els secrets i el certificat" >&2; exit 1; }
echo "Connexió amb $SERVIDOR correcta"
if [ -d /run/systemd/system ]; then systemctl daemon-reload; systemctl enable --now copia.timer; fi
