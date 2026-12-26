# L5 · Les claus

!!! abstract "En 1 minut"
    Una còpia sense xifrar regala l'empresa a qui la trobi. Una còpia xifrada **sense la clau** no serveix de res. Has d'evitar les dues coses alhora.

## On NO pot ser la clau

| Lloc | Per què falla |
| --- | --- |
| Només a `srv01` | El dia que la necessites, `srv01` no existeix |
| Dins de la còpia | És com tancar les claus dins del cotxe. Per això `copia.sh` exclou `/etc/copies` |
| Al gestor de contrasenyes que també ha caigut | Mira la trampa del cercle de la [L1](l01-pla.md) |
| Només al cap d'una persona | Es posa malalta, se'n va o s'oblida |

## El sobre

1. `alta.sh` ensenya la **clau de custòdia** una vegada.
2. Escriu-la **en paper**, amb l'equip, la data i com es fa servir. No la fotografiïs.
3. Sobre tancat i signat. Un a la caixa forta i un altre fora de l'edifici.
4. Apunta al pla **qui** el pot obrir, i que quan s'obre es canvia la clau.

I comprova-la **abans** de tancar el sobre:

```bash
sudo -u copies restic -r /srv/copies/srv01 cat config      # demana la clau: escriu la del paper
```

Si has copiat malament una lletra, val més saber-ho avui.

## Treure una clau

```bash
sudo -u copies restic -r /srv/copies/srv01 --password-file /etc/copies-servidor/claus/srv01 key list
sudo -u copies restic -r /srv/copies/srv01 --password-file /etc/copies-servidor/claus/srv01 key remove IDENTIFICADOR
```

!!! danger "🔒 Treure la clau no tanca la porta a qui ja hi ha entrat"
    Les claus de restic obren totes la mateixa **clau mestra**, que no canvia. Si algú ha tingut la clau i una còpia del repositori, `key remove` no el fa fora. Després d'un incident: **repositori nou**, amb claus
    noves, i el vell es guarda desconnectat mentre faci falta.

## Tot el que hi ha a dins

Una còpia de `/etc` porta `/etc/shadow`, claus privades de certificats i contrasenyes d'aplicacions. Si han robat una còpia, s'han de canviar **també** aquestes. Fes-ne la llista ara, no aquell dia.

## Comprova què has après

??? question "L'informàtic que ho va muntar tot ha plegat. Què has de canviar?"
    La contrasenya de xarxa de cada equip, les claus que coneixia i el sobre. I com que podria tenir la clau mestra, valora un repositori nou, sobretot si va poder emportar-se dades.

??? question "Per què la clau de manteniment pot ser a copies01, al costat de les dades?"
    Perquè `copies01` ha de llegir per comprovar i netejar. El preu és que qui entri a `copies01` ho pot llegir. El xifratge protegeix el trànsit, els discos retirats i el disc extern.

## Repte

Fes el sobre del teu grup i dona'l a un altre grup. Han de poder obrir el repositori seguint **només** el que hi has escrit, sense preguntar-te res.
