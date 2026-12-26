# Lab 1 · La primera restauració

| Camp | Valor |
| --- | --- |
| **Objectiu** | Tornar un fitxer, una carpeta d'un altre dia i unes files d'una taula, sense perdre res del que és nou |
| **Lliçons** | L2, L3 i L6 |
| **Durada** | 1 hora |

## Preparació

A `srv01`, amb la [L3](../l03-servidor.md) feta i PostgreSQL instal·lat (`sudo apt install postgresql`):

```bash
sudo touch /etc/copies/laboratori
sudo exemples/lab4-simulacre/prepara.sh 7      # posa-hi el número del teu grup
```

En un minut tens una empresa inventada amb **nou dies** de factures, contractes i comandes, i una còpia de cada dia.

Apunta l'hora en començar i en acabar cada cas.

## Cas A · «He esborrat el contracte 7»

```bash
sudo rm /srv/empresa/contractes/contracte-07.txt
```

```bash
sudo copies restore latest --tag dades --target /srv/tornat --include /srv/empresa/contractes/contracte-07.txt
sudo cp -a /srv/tornat/srv/empresa/contractes/contracte-07.txt /srv/empresa/contractes/
sudo rm -r /srv/tornat
```

Mira el resum de la primera ordre: si diu `Restored 0 files`, **no ha trobat res** i tampoc no ha donat cap error.

## Cas B · «Necessito la web com era fa cinc dies»

```bash
sudo copies snapshots --tag dades              # tria tu quina
sudo copies dump IDENTIFICADOR /srv/empresa/web/index.html
```

No la restauris encara: ensenya-la a qui la demana i pregunta si és aquella.

## Cas C · «He esborrat les comandes velles»

```bash
sudo -u postgres psql -d empresa -c 'DELETE FROM comandes WHERE dia < current_date - 3'
```

Mentrestant l'empresa ha continuat treballant. Si restaures la base sencera, **perds les comandes noves**. S'obre la còpia en una base a part i se'n tornen només les files que falten:

```bash
sudo copies dump --tag bd-empresa latest /empresa.dump > /tmp/empresa.dump
sudo -u postgres createdb rescat
sudo -u postgres pg_restore --exit-on-error -d rescat < /tmp/empresa.dump

sudo -u postgres psql -d empresa -c 'CREATE TABLE tornades (LIKE comandes)'
sudo -u postgres psql -q -d rescat -c '\copy comandes TO STDOUT' |
  sudo -u postgres psql -q -d empresa -c '\copy tornades FROM STDIN'
sudo -u postgres psql -d empresa \
  -c 'INSERT INTO comandes SELECT * FROM tornades ON CONFLICT (id) DO NOTHING' \
  -c 'DROP TABLE tornades' -c 'SELECT count(*) FROM comandes'
sudo -u postgres dropdb rescat && rm /tmp/empresa.dump
```

Han de ser **225**.

## Lliurament

| Cas | Minuts | Quina còpia has fet servir i per què | Com has comprovat que era bona |
| --- | --- | --- | --- |
| A | | | |
| B | | | |
| C | | | |

## Preguntes

1. Al cas C, què fa `ON CONFLICT (id) DO NOTHING`? Què passaria sense?
2. I si en lloc d'esborrar comandes les haguessin **modificat**? Funcionaria el mateix?
3. Quin dels tres casos hauria resolt una paperera?

??? success "Respostes"
    1. Salta les files que ja hi són. Sense, la primera repetida faria fallar tota la inserció.
    2. No: les files modificades ja hi són i es saltarien. Caldria comparar les dues taules i decidir fila per fila.
    3. L'A, si s'hagués esborrat des d'un escriptori. `rm` no fa servir cap paperera.
