#!/bin/bash
# Baixa restic de la publicació oficial i només l'instal·la si l'empremta és la que hi ha escrita aquí.
set -euo pipefail
VERSIO=0.20.0
SHA256=0ccd9fa7885074a24603b051e01bf9bd8b5e45d6a1791e9d9887e9e9372107f7   # linux_amd64
[ "$(id -u)" -eq 0 ] || { echo "Cal sudo" >&2; exit 1; }
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
command -v bunzip2 >/dev/null || apt-get install -y -q bzip2
curl -fsSL --proto '=https' -o "$T/restic.bz2" "https://github.com/restic/restic/releases/download/v$VERSIO/restic_${VERSIO}_linux_amd64.bz2"
echo "$SHA256  $T/restic.bz2" | sha256sum -c --quiet || { echo "L'empremta no coincideix: no s'instal·la" >&2; exit 1; }
bunzip2 "$T/restic.bz2"
install -m 755 "$T/restic" /usr/local/bin/restic
restic version
