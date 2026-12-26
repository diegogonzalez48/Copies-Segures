#!/bin/bash
# La còpia de cada nit: primer les bases de dades, després els fitxers. Qualsevol error fa fallar el servei.
# Els arguments es passen a restic (el lab 4 hi posa --time).
set -euo pipefail
umask 077
exec 9>/run/lock/copia.lock
flock -n 9 || { echo "Ja n'hi ha una en marxa" >&2; exit 1; }

# Usuaris i permisos del servidor PostgreSQL, que pg_dump no copia.
copies backup -q --tag rols "$@" --stdin-filename rols.sql \
  --stdin-from-command -- runuser -u postgres -- pg_dumpall --globals-only
while read -r base; do
  [ -n "$base" ] || continue
  # --stdin-from-command: si pg_dump falla, restic no desa res i torna error. Amb una canonada, no.
  copies backup -q --tag "bd-$base" "$@" --stdin-filename "$base.dump" \
    --stdin-from-command -- runuser -u postgres -- pg_dump --format=custom --compress=0 "$base"
done < /etc/copies/bases.txt

# Una còpia per a cada llista: dades.txt i sistema.txt. Juntes, un desastre a les dades quedaria amagat entre els fitxers de /etc.
# Codi 3 = hi ha fitxers que no s'han pogut llegir. També és un error.
for llista in /etc/copies/que.d/*.txt; do
  copies backup -q --tag "$(basename "$llista" .txt)" "$@" --files-from "$llista" --exclude /etc/copies --one-file-system
done
echo "Còpia completa"
