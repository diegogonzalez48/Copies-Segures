#!/bin/bash
# La solució del lab 4, ordre per ordre. També la fa servir proves/prova.sh.
set -euo pipefail
# 1. Contenir i desar proves abans de tocar res.
systemctl stop copia.timer 2>/dev/null || true
mkdir -p /var/evidencies
cp -a /srv/LLEGEIX-ME.txt /srv/empresa /var/evidencies/
# 2. Quina còpia és bona? L'última de dades ja està espatllada: la d'abans.
llista() { copies snapshots --json --tag "$1" | python3 -c 'import json,sys
for s in sorted(json.load(sys.stdin), key=lambda s: s["time"]): print(s["short_id"])'; }
mapfile -t F < <(llista dades)
BONA=${F[-2]}
# 3. Quan va entrar? Es busca el primer dia que surt la tasca que ningú no reconeix.
copies find --json actualitza-cache > /var/evidencies/quan.json
cp -a /etc/cron.d/actualitza-cache /var/evidencies/
rm -f /etc/cron.d/actualitza-cache /usr/local/bin/actualitza-cache
# 4. Restaurar a un costat, mirar-ho i posar-ho al lloc.
rm -rf /srv/restaura; copies restore -q "$BONA" --target /srv/restaura --include /srv/empresa
[ -z "$(find /srv/restaura -name '*.perdut')" ]
rm -rf /srv/empresa; mv /srv/restaura/srv/empresa /srv/empresa; rm -rf /srv/restaura
# 5. La base: rols i dades.
copies dump --tag bd-empresa latest /empresa.dump > /var/evidencies/empresa.dump
runuser -u postgres -- createdb empresa
runuser -u postgres -- pg_restore --exit-on-error -d empresa < /var/evidencies/empresa.dump
