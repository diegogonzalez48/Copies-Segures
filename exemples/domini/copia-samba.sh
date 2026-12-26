#!/bin/bash
# Còpia d'un domini Samba AD sencer, amb el servei en marxa, i comprovació que es pot obrir.
# S'executa al controlador. Ús: sudo copia-samba.sh CARPETA
set -euo pipefail
DESTI=${1:?"Ús: copia-samba.sh CARPETA"}
umask 077; mkdir -p "$DESTI"
samba-tool domain backup offline --targetdir="$DESTI" >/dev/null
F=$(find "$DESTI" -name '*.tar.bz2' -printf '%T@ %p\n' | sort -n | tail -1 | cut -d' ' -f2-)
tar -tjf "$F" > "$DESTI/contingut.txt"
grep -q 'private/sam.ldb$' "$DESTI/contingut.txt" || { echo "La còpia no té la base del domini" >&2; exit 1; }
rm "$DESTI/contingut.txt"
echo "$F"
