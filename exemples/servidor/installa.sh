#!/bin/bash
# copies01: rest-server en mode «només afegir», amb TLS i un usuari sense privilegis. Es pot tornar a executar.
set -euo pipefail
cd "$(dirname "$0")"
VERSIO=0.15.0
SHA256=822e3d7211077305ec358a8c6548ef46307ae53f71bc6a4a6da72ac53e35e007   # linux_amd64
NOM=${NOM:-copies01.empresa.lab}
IP=${IP:-10.10.10.50}
[ "$(id -u)" -eq 0 ] || { echo "Cal sudo" >&2; exit 1; }

command -v htpasswd >/dev/null || apt-get install -y -q apache2-utils
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
curl -fsSL --proto '=https' -o "$T/r.tar.gz" "https://github.com/restic/rest-server/releases/download/v$VERSIO/rest-server_${VERSIO}_linux_amd64.tar.gz"
echo "$SHA256  $T/r.tar.gz" | sha256sum -c --quiet || { echo "L'empremta no coincideix: no s'instal·la" >&2; exit 1; }
tar -xzf "$T/r.tar.gz" -C "$T" --strip-components=1
install -m 755 "$T/rest-server" /usr/local/bin/rest-server

id copies >/dev/null 2>&1 || useradd --system --home-dir /srv/copies --shell /usr/sbin/nologin copies
install -d -m 700 -o copies -g copies /srv/copies /etc/copies-servidor /etc/copies-servidor/claus
[ -e /etc/copies-servidor/usuaris ] || install -m 600 -o copies -g copies /dev/null /etc/copies-servidor/usuaris

# Certificat propi de laboratori. Amb la CA de C037 (step-ca), posa aquí el seu.
if [ ! -e /etc/copies-servidor/tls.key ]; then
  openssl req -x509 -newkey rsa:3072 -nodes -days 397 -subj "/CN=$NOM" -addext "subjectAltName=DNS:$NOM,IP:$IP" \
    -keyout "$T/tls.key" -out "$T/tls.crt" 2>/dev/null
  install -m 600 -o copies -g copies "$T/tls.key" /etc/copies-servidor/tls.key
  install -m 644 -o copies -g copies "$T/tls.crt" /etc/copies-servidor/tls.crt
fi

install -m 755 manteniment.sh fora.sh alta.sh /usr/local/sbin/
install -m 755 vigila.py /usr/local/sbin/copies-vigila
install -m 644 rest-server.service copies-manteniment.service copies-manteniment.timer /etc/systemd/system/
if [ -d /run/systemd/system ]; then
  systemctl daemon-reload
  systemctl enable --now copies-manteniment.timer
  systemctl enable rest-server; systemctl restart rest-server
  systemctl is-active rest-server
fi
