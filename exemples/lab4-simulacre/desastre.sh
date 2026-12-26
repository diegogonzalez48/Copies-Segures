#!/bin/bash
# El dia dolent. No xifra res ni es propaga: només espatlla les dades inventades de prepara.sh i engega el cronòmetre.
set -euo pipefail
[ "$(id -u)" -eq 0 ] || { echo "Cal sudo" >&2; exit 1; }
[ -e /etc/copies/laboratori ] && [ -e /var/lib/simulacre/bo.json ] || { echo "Primer, prepara.sh en una màquina de laboratori" >&2; exit 1; }
find /srv/empresa -type f -print0 | while IFS= read -r -d '' f; do
  head -c "$(stat -c %s "$f")" /dev/urandom > "$f.perdut"; rm "$f"
done
runuser -u postgres -- psql -qX -d postgres -c 'DROP DATABASE empresa WITH (FORCE)'
printf 'Els vostres fitxers ja no hi són. Còpies incloses.\n' > /srv/LLEGEIX-ME.txt
copies forget --keep-last 1 --prune >/dev/null 2>&1 || true
# I la còpia de la nit s'executa igualment.
copia.sh >/dev/null 2>&1 || true
copies backup -q --tag dades --files-from /etc/copies/que.d/dades.txt
date +%s > /var/lib/simulacre/inici
cat /srv/LLEGEIX-ME.txt
echo "Cronòmetre en marxa: $(date +%T)"
