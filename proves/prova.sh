#!/bin/bash
# Prova tot el curs en UNA màquina d'un sol ús (Ubuntu 26.04): servidor, client, vigilància, intrús i simulacre.
# A la màquina hi crea usuaris, serveis i bases de dades: no l'executis en cap equip que vulguis conservar.
set -euo pipefail
cd "$(dirname "$0")/.."
[ "$(id -u)" -eq 0 ] || { echo "Cal sudo" >&2; exit 1; }
[ "${CI:-}" = true ] || [ "${1:-}" = "--sí" ] || { echo "Només en una màquina d'un sol ús: prova.sh --sí" >&2; exit 1; }
export DEBIAN_FRONTEND=noninteractive no_proxy="${no_proxy:-},copies01.empresa.lab" NO_PROXY="${NO_PROXY:-},copies01.empresa.lab"
n=0
be() { n=$((n + 1)); echo "BÉ  $*"; }
mal() { echo "MAL $*" >&2; exit 1; }
surt() { local e=$1 r=0; shift; "$@" >/tmp/sortida 2>&1 || r=$?; [ "$r" -eq "$e" ] || { cat /tmp/sortida; mal "codi $r en lloc de $e: $*"; }; }
com_copies() { runuser -u copies -- env RESTIC_CACHE_DIR=/srv/copies/.cache "$@"; }
compta() { python3 -c 'import json,sys; print(len(json.load(sys.stdin)))'; }

echo "== Pla"
surt 1 python3 exemples/pla/pla.py exemples/pla/pla.csv --avui 2026-12-26
grep -q "^4 avisos" /tmp/sortida || mal "el pla d'exemple ha de donar 4 avisos"
surt 1 python3 exemples/pla/pla.py exemples/lab3-heretat/pla.csv; grep -q "circular" /tmp/sortida || mal "dependència circular"
be "ordre i avisos del pla; dependència circular detectada"

echo "== Servidor"
apt-get update -q >/dev/null; apt-get install -y -q postgresql apache2-utils bzip2 >/dev/null
grep -q copies01.empresa.lab /etc/hosts || echo "127.0.0.1 copies01.empresa.lab" >> /etc/hosts
exemples/installa-restic.sh; IP=127.0.0.1 exemples/servidor/installa.sh
if [ -d /run/systemd/system ]; then
  systemctl start postgresql
  systemd-analyze verify /etc/systemd/system/rest-server.service /etc/systemd/system/copies-manteniment.{service,timer}
  systemd-analyze security rest-server --no-pager | tail -1
else
  runuser -u copies -- /usr/local/bin/rest-server --path /srv/copies --listen :8000 --append-only --private-repos --htpasswd-file /etc/copies-servidor/usuaris \
    --tls --tls-min-ver 1.3 --tls-cert /etc/copies-servidor/tls.crt --tls-key /etc/copies-servidor/tls.key >/tmp/rest.log 2>&1 &
fi
sleep 2
alta.sh srv01 > /tmp/srv01; alta.sh srv02 > /tmp/srv02; chmod 600 /tmp/srv0?; sleep 1
XARXA=$(sed -n 's/.*xarxa: *//p' /tmp/srv01) CLAU=$(sed -n 's/.*repositori: *//p' /tmp/srv01); export XARXA CLAU
CUSTODIA=$(sed -n 's/.*custòdia: *//p' /tmp/srv01)
EQUIP=srv01 exemples/client/installa.sh /etc/copies-servidor/tls.crt
[ ! -d /run/systemd/system ] || { systemd-analyze verify /etc/systemd/system/copia.{service,timer}; systemctl stop copia.timer copies-manteniment.timer; }
touch /etc/copies/laboratori
be "servidor amb TLS, alta de dos equips i client connectat"

echo "== Simulacre (lab 4)"
exemples/lab4-simulacre/prepara.sh 3 | tail -1
rm -rf /srv/copies/srv02 /etc/copies-servidor/claus/srv02
surt 1 exemples/lab4-simulacre/prepara.sh 3
surt 0 com_copies copies-vigila; be "nou dies de còpies i cap avís"
cp /etc/copies/bases.txt /tmp/bases; echo no_existeix > /etc/copies/bases.txt
A=$(copies snapshots --json --tag bd-no_existeix | compta); surt 1 copia.sh
[ "$(copies snapshots --json --tag bd-no_existeix | compta)" -eq "$A" ] || mal "ha desat un bolcat fallit"
cp /tmp/bases /etc/copies/bases.txt; be "un bolcat que falla fa fallar la còpia i no es desa"
RESTIC_PASSWORD=$CUSTODIA com_copies restic -q -r /srv/copies/srv01 cat config >/dev/null; be "la clau de custòdia obre el repositori"

if [ -d /run/systemd/system ]; then
  systemctl start copia.service; systemctl start copies-manteniment.service; be "els serveis de systemd fan la còpia i el manteniment"
else com_copies manteniment.sh; fi

mkdir -p /mnt/fora; surt 1 exemples/servidor/fora.sh /mnt/fora
mount -t tmpfs tmpfs /mnt/fora; exemples/servidor/fora.sh /mnt/fora | grep "al disc"; umount /mnt/fora
be "disc extern: es nega a copiar si no està muntat, i copia si ho està"

exemples/lab4-simulacre/desastre.sh
surt 1 com_copies copies-vigila; grep -q "dades.*100 %" /tmp/sortida || { cat /tmp/sortida; mal "el vigilant no ha vist el desastre"; }
surt 1 com_copies manteniment.sh; be "el vigilant veu el desastre i el manteniment no esborra res"
surt 1 python3 exemples/lab4-simulacre/comprova.py
proves/solucio-lab4.sh; python3 exemples/lab4-simulacre/comprova.py; be "simulacre resolt"

echo "== Intrús (lab 2)"
alta.sh srv02 > /tmp/srv02; exemples/lab2-intrus/atacs.sh | tee /tmp/atacs
[ "$(grep -c ATURAT /tmp/atacs)" -eq 5 ] && [ "$(grep -c PASSA /tmp/atacs)" -eq 2 ] || mal "han de quedar aturats 5 intents de 7"
forget() { com_copies restic -r /srv/copies/srv01 --password-file /etc/copies-servidor/claus/srv01 forget --dry-run --json --group-by host,tags --tag dades "$@" |
  python3 -c 'import json,sys; print(sum(s["paths"]==["/srv/empresa"] for g in json.load(sys.stdin) for s in g["remove"] or []))'; }
Q=$(forget --keep-daily 7); D=$(forget --keep-within 14d)
echo "Còpies bones que s'esborrarien: $Q per quantitat, $D per dates"
[ "$Q" -gt 0 ] && [ "$D" -eq 0 ] || mal "la neteja per dates no ha d'esborrar cap còpia bona"
be "cinc intents aturats; la neteja per dates conserva les còpies bones"
mkdir -p /srv/copies-velles; mv /srv/copies/srv01 "/srv/copies-velles/srv01-$(date +%s)"
alta.sh srv01 > /tmp/srv01; sleep 1; XARXA=$(sed -n 's/.*xarxa: *//p' /tmp/srv01) CLAU=$(sed -n 's/.*repositori: *//p' /tmp/srv01)
EQUIP=srv01 exemples/client/installa.sh /etc/copies/tls.crt >/dev/null; exemples/lab4-simulacre/prepara.sh 7 >/dev/null
rm /srv/empresa/contractes/contracte-07.txt
copies restore -q latest --tag dades --target /srv/tornat --include /srv/empresa/contractes/contracte-07.txt
[ -s /srv/tornat/srv/empresa/contractes/contracte-07.txt ] || mal "lab 1, cas A"; rm -r /srv/tornat
be "repositori nou després de l'incident, i lab 1"

echo "== Domini (Samba)"
apt-get install -y -q samba samba-ad-dc winbind krb5-user >/dev/null
rm -f /etc/samba/smb.conf
samba-tool domain provision --realm=EMPRESA.LAB --domain=EMPRESA --adminpass="Prova-$(openssl rand -hex 8)" --server-role=dc >/dev/null 2>&1
samba-tool user create marta "Prova-$(openssl rand -hex 8)" >/dev/null
rm -rf /tmp/ad; F=$(exemples/domini/copia-samba.sh /tmp/ad); exemples/domini/prova-samba.sh "$F" | tee /tmp/sortida
grep -q marta /tmp/sortida || mal "la còpia del domini no té la Marta"
be "domini copiat i obert en un altre lloc"
echo; echo "$n comprovacions correctes"
