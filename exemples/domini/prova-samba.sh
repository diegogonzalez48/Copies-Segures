#!/bin/bash
# Obre una còpia del domini en una carpeta a part i diu què hi ha. No engega cap domini.
# Ús: sudo prova-samba.sh CÒPIA.tar.bz2
set -euo pipefail
COPIA=${1:?"Ús: prova-samba.sh CÒPIA.tar.bz2"}
umask 077; T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
samba-tool domain backup restore --backup-file="$COPIA" --newservername=DCPROVA --host-ip=127.0.0.1 --targetdir="$T/ad" >"$T/log" 2>&1 || { tail -5 "$T/log" >&2; exit 1; }
echo "Usuaris: $(samba-tool user list -s "$T/ad/etc/smb.conf" -H "$T/ad/private/sam.ldb" | sort | paste -sd' ')"
