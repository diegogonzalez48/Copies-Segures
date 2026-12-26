# L6 · Bases de dades

!!! abstract "En 1 minut"
    Copiar els fitxers d'una base de dades en marxa dona una barreja de moments diferents. S'ha de demanar la còpia **a la base de dades**, i després **obrir-la** per saber si és bona.

## Tres maneres, i quan

| Manera | RPO | Quan |
| --- | --- | --- |
| **Bolcat** (`pg_dump`, `mariadb-dump`) | L'última còpia | Bases petites i mitjanes. És el del curs |
| **Còpia base + WAL** | Segons o minuts | Quan una nit és massa. Es fa al [lab 3 de SQL segur](https://diegogonzalez48.github.io/SQL-Segur/labs/lab3-rescat/) |
| **Instantània de tota la màquina** | L'última còpia | Com a segona xarxa, amb l'agent de convidat |

## El bolcat que menteix

Molts servidors tenen aquesta línia. Aquí, el nom de la base **està mal escrit**:

```bash
pg_dump empresa_web 2>/dev/null | gzip > copia.sql.gz ; echo "codi $?"
gzip -t copia.sql.gz && echo "fitxer correcte"
stat -c '%s bytes' copia.sql.gz
```

```text
codi 0
fitxer correcte
20 bytes
```

Tot diu que ha anat bé, i a dins no hi ha **res**. El codi és el de `gzip`, que ha comprimit el no-res perfectament.

Dues solucions: `set -o pipefail`, o el que fem al curs:

```bash
sudo copies backup --tag bd-empresa --stdin-filename empresa.dump \
  --stdin-from-command -- runuser -u postgres -- pg_dump --format=custom --compress=0 empresa
```

Amb el nom mal escrit, restic s'atura, no desa res i torna un error:

```text
Fatal: unable to save snapshot: failed to save /empresa_web.dump: Fatal: command failed: exit status 1
```

`--compress=0` és perquè la compressió la fa restic: un bolcat ja comprimit canvia sencer cada nit i no es pot deduplicar.

## No t'oblidis dels usuaris

`pg_dump` copia una base, però no els **rols** ni les seves contrasenyes, que són de tot el servidor. Per això `copia.sh` fa també `pg_dumpall --globals-only`.

## Provar-la

```bash
sudo copies dump --tag bd-empresa latest /empresa.dump > /tmp/empresa.dump
sudo -u postgres createdb prova_restauracio
sudo -u postgres pg_restore --exit-on-error -d prova_restauracio < /tmp/empresa.dump
sudo -u postgres psql -d prova_restauracio -c 'SELECT count(*), max(dia) FROM comandes'
sudo -u postgres dropdb prova_restauracio && rm /tmp/empresa.dump
```

El recompte i la **data més nova** diuen més que qualsevol «OK»: comprova que la data és d'ahir.

## MariaDB

```bash
mariadb-dump --single-transaction --routines --events --databases empresa
```

`--single-transaction` dona una imatge coherent sense aturar ningú, però només amb taules InnoDB.

## Comprova què has après

??? question "Per què `gzip -t` no serveix per saber si la còpia és bona?"
    Perquè comprova que l'embolcall és correcte, no el que hi ha a dins. Un fitxer buit ben comprimit és correcte.

??? question "La còpia es fa a les 2 i la base cau a les 18. Què s'ha perdut?"
    Setze hores de feina. Si l'RPO és de 4 hores, cal fer bolcats cada 4 hores o arxivar el WAL.

## Repte

Escriu el nom d'una base que no existeix a `/etc/copies/bases.txt` i executa `sudo copia.sh; echo $?`. Què es copia i què no? T'hi trobaràs un detall de l'ordre en què es fan les coses. Deixa-ho com estava.

??? success "Solució"
    Es desa `rols`, falla el bolcat i el guió s'atura: aquella nit **tampoc** es copien els fitxers. Es veu de seguida, perquè el servei falla. Una altra opció seria continuar i fallar al final: escriu-la i compara.
