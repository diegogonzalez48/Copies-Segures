#!/bin/bash
# Munta empresa.lab en una màquina d'un sol ús, amb nou dies de vida i de còpies. Cal client/installa.sh fet i PostgreSQL.
# Ús: sudo ./prepara.sh [LLAVOR]      La llavor canvia les dades: un número diferent per a cada grup.
set -euo pipefail
cd "$(dirname "$0")"
[ "$(id -u)" -eq 0 ] || { echo "Cal sudo" >&2; exit 1; }
[ -e /etc/copies/laboratori ] || { echo "Només en una màquina de laboratori: sudo touch /etc/copies/laboratori" >&2; exit 1; }
LLAVOR=${1:-1}
HIHA=$(copies snapshots --json --tag dades) || { echo "No es pot llegir el repositori: comprova-ho amb «sudo copies snapshots»" >&2; exit 1; }
if [ "$HIHA" != "[]" ]; then
  echo "El repositori ja té còpies de dades i es barrejarien. Comença'n un de nou: vegeu l'annex B" >&2; exit 1
fi
sql() { runuser -u postgres -- psql -qAtX -v ON_ERROR_STOP=1 "$@"; }
install -d -m 700 /var/lib/simulacre
rm -rf /srv/empresa /var/evidencies /var/lib/simulacre/* /etc/cron.d/actualitza-cache /usr/local/bin/actualitza-cache /srv/LLEGEIX-ME.txt
sql -d postgres -c 'DROP DATABASE IF EXISTS empresa' -c 'CREATE DATABASE empresa' 2>/dev/null
sql -d empresa -c 'CREATE TABLE clients(id int PRIMARY KEY, nom text NOT NULL)' \
  -c 'CREATE TABLE comandes(id int PRIMARY KEY, client int NOT NULL REFERENCES clients, import numeric(8,2) NOT NULL, dia date NOT NULL)' \
  -c "SELECT setseed(1.0/$((LLAVOR + 1)))" -c "INSERT INTO clients SELECT g, 'Client ' || g FROM generate_series(1,40) g"

for dia in 9 8 7 6 5 4 3 2 1; do
  python3 feina.py "$LLAVOR" "$dia"
  sql -d empresa -c "INSERT INTO comandes SELECT (9-$dia)*25+g, 1+((g*7+$LLAVOR+$dia)%40), 10+((g*37+$LLAVOR*13+$dia*101)%9000)/10.0, current_date-$dia FROM generate_series(1,25) g"
  if [ "$dia" -eq 4 ]; then
    # L'entrada: una tasca que ningú no ha posat. Aquí només escriu la data; a la vida real, obriria la porta.
    printf '#!/bin/sh\ndate > /run/actualitza-cache\n' > /usr/local/bin/actualitza-cache; chmod 755 /usr/local/bin/actualitza-cache
    echo '*/10 * * * * root /usr/local/bin/actualitza-cache' > /etc/cron.d/actualitza-cache
  fi
  copia.sh --time "$(date -d "-$dia day 22:00" '+%F %T')" >/dev/null
  echo "Fa $dia dies: copiat"
done
python3 comprova.py --desa
