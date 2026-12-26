#!/bin/bash
# Cada nit, a copies01 i com a usuari «copies»: mira, comprova i esborra el que és vell.
# Si hi ha res d'estrany NO esborra: una còpia de més mai no fa mal.
set -euo pipefail
export RESTIC_CACHE_DIR=/srv/copies/.cache
CLAUS=/etc/copies-servidor/claus

if ! copies-vigila; then
  echo "Hi ha avisos: no s'esborra res fins que ho miri una persona" >&2
  exit 1
fi
for clau in "$CLAUS"/*; do
  equip=$(basename "$clau")
  export RESTIC_REPOSITORY=/srv/copies/$equip RESTIC_PASSWORD_FILE=$clau
  echo "== $equip"
  # Llegeix un 5 % de les dades cada nit, a l'atzar, a més de l'estructura sencera.
  restic check -q --read-data-subset=5%
  # Per DATES i no per quantitat: vegeu el lab 2.
  restic forget -q --group-by host,tags --keep-within 14d --keep-within-weekly 2m --keep-within-monthly 1y --prune
done
echo "Manteniment correcte"
