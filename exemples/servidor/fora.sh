#!/bin/bash
# Porta les còpies a un disc que després es desconnecta. S'executa a copies01.
# Ús: sudo fora.sh /mnt/fora
set -euo pipefail
DESTI=${1:?"Ús: fora.sh CARPETA_DEL_DISC"}
[ "$(id -u)" -eq 0 ] || { echo "Cal sudo" >&2; exit 1; }
# Si el disc no està muntat, la còpia aniria a parar al disc del sistema i ningú no se n'adonaria.
mountpoint -q "$DESTI" || { echo "$DESTI no és un disc muntat" >&2; exit 1; }
umask 077
for clau in /etc/copies-servidor/claus/*; do
  equip=$(basename "$clau")
  export RESTIC_REPOSITORY=$DESTI/$equip RESTIC_PASSWORD_FILE=$clau
  ORIGEN=(--from-repo "/srv/copies/$equip" --from-password-file "$clau")
  [ -e "$RESTIC_REPOSITORY/config" ] || restic init -q "${ORIGEN[@]}" --copy-chunker-params
  restic copy -q "${ORIGEN[@]}"
  restic check -q
  echo "$equip: $(restic snapshots --json | python3 -c 'import json,sys; print(len(json.load(sys.stdin)))') còpies al disc"
done
sync
echo "Ara desmunta'l i desendolla'l: umount $DESTI"
