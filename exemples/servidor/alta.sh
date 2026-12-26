#!/bin/bash
# Dona d'alta un equip a copies01: usuari, repositori xifrat i tres claus (equip, manteniment i custòdia).
# Ús: sudo alta.sh srv01     Els secrets surten UNA vegada per pantalla.
set -euo pipefail
EQUIP=${1:?"Ús: alta.sh EQUIP"}
[[ $EQUIP =~ ^[a-z0-9-]+$ ]] || { echo "Nom d'equip no vàlid" >&2; exit 1; }
[ "$(id -u)" -eq 0 ] || { echo "Cal sudo" >&2; exit 1; }
D=/etc/copies-servidor; REPO=/srv/copies/$EQUIP
[ ! -e "$REPO" ] || { echo "$EQUIP ja existeix" >&2; exit 1; }
com() { runuser -u copies -- env HOME=/srv/copies RESTIC_CACHE_DIR=/srv/copies/.cache "$@"; }

umask 077
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT; chown copies "$T"
for c in xarxa equip manteniment custodia; do openssl rand -hex 24 > "$T/$c"; done
chown copies "$T"/*
htpasswd -iB "$D/usuaris" "$EQUIP" < "$T/xarxa" 2>/dev/null
pkill -HUP -x rest-server || true   # que rellegeixi els usuaris ara, i no d'aquí a mig minut

com restic init -q -r "$REPO" --password-file "$T/equip"
for c in manteniment custodia; do
  com restic key add -q -r "$REPO" --password-file "$T/equip" --new-password-file "$T/$c" --user "$c" --host copies01 >/dev/null
done
install -m 600 -o copies -g copies "$T/manteniment" "$D/claus/$EQUIP"

cat <<FI
Per a $EQUIP (client/installa.sh te'ls demanarà):
  contrasenya de xarxa:  $(cat "$T/xarxa")
  clau del repositori:   $(cat "$T/equip")
Per al sobre tancat, fora de copies01 i de $EQUIP:
  clau de custòdia:      $(cat "$T/custodia")
FI
