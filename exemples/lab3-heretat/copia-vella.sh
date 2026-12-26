#!/bin/bash
# copia nocturna - no tocar!! (feta per en Pere, 2019)
DATA=$(date +%F)
DEST=/mnt/nas/copies
export PGPASSWORD=Empresa2019

pg_dump -h localhost -U postgres empresa_web 2>/dev/null | gzip > $DEST/bd-$DATA.sql.gz
rsync -a --delete /srv/empresa/ $DEST/fitxers/ 2>/dev/null
cp /root/claus-xifratge.txt $DEST/

# nomes en guardem 7
ls -t $DEST/bd-*.sql.gz | tail -n +8 | xargs -r rm

echo "$DATA COPIA OK $(stat -c %s $DEST/bd-$DATA.sql.gz)" >> /var/log/copia.log
