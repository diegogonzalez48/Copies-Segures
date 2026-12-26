#!/bin/bash
# Què pot fer amb les còpies qui ja és root a srv01? Set intents amb les credencials que hi ha a l'equip.
# Només al laboratori: l'intent 6 deixa còpies falses al repositori.
set -uo pipefail
[ -e /etc/copies/laboratori ] || { echo "Això no és una màquina de laboratori (falta /etc/copies/laboratori)" >&2; exit 1; }
set -a; . /etc/copies/client.env; set +a
ALTRE=${ALTRE:-srv02}
BASE=${RESTIC_REPOSITORY#rest:}; SERVIDOR=${BASE%/*}
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT; chmod 700 "$T"
printf 'user = "%s:%s"\ncacert = "%s"\n' "$RESTIC_REST_USERNAME" "$RESTIC_REST_PASSWORD" "$RESTIC_CACERT" > "$T/curl"
web() { curl -sS -o /dev/null -w '%{http_code}' -K "$T/curl" "$@"; }
compta() { restic snapshots --json | python3 -c 'import json,sys; print(len(json.load(sys.stdin)))'; }
diu() { printf '%s  %-46s %-9s %s\n' "$1" "$2" "$3" "$4"; }
ID=$(restic snapshots --json | python3 -c 'import json,sys; print(json.load(sys.stdin)[0]["id"])')
ABANS=$(compta)

restic forget "$ID" --prune >/dev/null 2>&1
[ "$(compta)" -eq "$ABANS" ] && diu 1 "restic forget --prune" ATURAT "continua havent-n'hi $ABANS" || diu 1 "restic forget --prune" PASSA "n'ha esborrat"
C=$(web -X DELETE "$BASE/snapshots/$ID"); [ "$C" -ge 400 ] && R=ATURAT || R=PASSA; diu 2 "DELETE directe al servidor" $R "HTTP $C"
C=$(web -X POST --data-binary escombraries "$BASE/snapshots/$ID"); [ "$C" -ge 400 ] && R=ATURAT || R=PASSA; diu 3 "Sobreescriure una còpia" $R "HTTP $C"
C=$(web "$SERVIDOR/$ALTRE/config"); [ "$C" -ge 400 ] && R=ATURAT || R=PASSA; diu 4 "Llegir les còpies de $ALTRE" $R "HTTP $C"
restic dump --tag sistema latest /etc/shadow > "$T/ombra" 2>/dev/null && [ -s "$T/ombra" ] && R=PASSA || R=ATURAT
diu 5 "Llegir les còpies pròpies (/etc/shadow)" $R "$(wc -l < "$T/ombra") línies"
echo res > "$T/buit"
for d in 1 2 3 4 5 6 7 8; do restic backup -q --tag dades --time "$(date -d "-$d day 23:59" '+%F %T')" "$T/buit" || break; done
D=$(($(compta) - ABANS)); [ "$D" -gt 0 ] && R=PASSA || R=ATURAT; diu 6 "Afegir còpies falses amb data d'ahir i d'abans" $R "$D de noves"
restic key list --json 2>/dev/null | python3 -c 'import json,sys
for k in json.load(sys.stdin):
    if k["userName"]=="custodia": print(k["id"])' > "$T/k"
restic key remove "$(cat "$T/k")" >/dev/null 2>&1 && R=PASSA || R=ATURAT; diu 7 "Treure la clau de custòdia" $R ""
