# L4 · Cada nit, i que avisi

!!! abstract "En 1 minut"
    Les còpies no fallen amb soroll: **deixen de fer-se**, i ningú no ho nota. Cal que algú que no sigui `srv01` miri cada matí si han arribat i si tenen bona pinta.

## La còpia

```bash title="exemples/client/copia.sh"
--8<-- "exemples/client/copia.sh"
```

Tres detalls que la fan fiable:

- `set -euo pipefail` i el codi de sortida: si alguna cosa falla, **falla el servei** i es veu a `systemctl --failed`.
- `--stdin-from-command`: si el bolcat falla, restic **no desa res**. Amb una canonada, desaria un fitxer buit.
- `flock`: si la d'ahir encara dura, no en comença una altra.

```ini title="exemples/client/copia.timer"
--8<-- "exemples/client/copia.timer"
```

```bash
systemctl list-timers copia.timer      # quan toca
sudo systemctl start copia.service     # fes-la ara
journalctl -u copia.service -n 20      # què ha dit
```

## El vigilant

S'executa a `copies01`, perquè un `srv01` aturat no pot avisar de res:

```bash
sudo -u copies copies-vigila
```

```text
srv01      bd-empresa    9 còpies   l'última fa  25.4 h   41df07c8
srv01      dades        10 còpies   l'última fa   0.0 h   1570fa11
AVÍS  srv01 [dades] 1570fa11 (2026-12-25T23:24): 100 % dels fitxers són nous o han canviat
srv01      rols         10 còpies   l'última fa   0.0 h   45528724
srv01      sistema       9 còpies   l'última fa  25.4 h   b876c9d3
```

| Avisa si… | Pot voler dir |
| --- | --- |
| L'última té més de 26 hores | La còpia no s'ha fet |
| Més del 40 % dels fitxers són nous o han canviat | Algú els està xifrant, o has fet una migració |
| Ocupa un 30 % menys | S'ha esborrat alguna cosa, o és una còpia falsa |
| Té data del futur | Rellotge espatllat, o trampa |

!!! tip "Una llista per a cada cosa"
    La primera versió d'aquest curs ho copiava tot junt. Al simulacre es van destruir **tots** els fitxers de l'empresa i el vigilant **no va dir res**: eren 116 enmig dels més de mil de `/etc`, i no arribaven al 40 %.
    Des de llavors, `dades` i `sistema` són còpies separades. Assajar serveix per a això.

??? example "vigila.py"
    ```python title="exemples/servidor/vigila.py"
    --8<-- "exemples/servidor/vigila.py"
    ```

## Netejar

```bash title="exemples/servidor/manteniment.sh"
--8<-- "exemples/servidor/manteniment.sh"
```

L'ordre importa: **primer es mira, després s'esborra**. Si hi ha un sol avís, no s'esborra res. Quan has mirat un avís i saps que és bo (una migració, per exemple), apunta l'identificador de la còpia a
`/etc/copies-servidor/vist.txt` i l'endemà la neteja continua.

`restic check --read-data-subset=5%` llegeix cada nit un tros diferent del repositori i troba els discos que comencen a fallar.

## El disc desconnectat

```bash
sudo mount /dev/disk/by-label/FORA /mnt/fora
sudo fora.sh /mnt/fora
sudo umount /mnt/fora        # i DESENDOLLA'L
```

??? example "fora.sh"
    ```bash title="exemples/servidor/fora.sh"
    --8<-- "exemples/servidor/fora.sh"
    ```

Dos discos que s'alternen cada setmana són millors que un: n'hi ha sempre un fora mentre l'altre es fa. I `fora.sh` es nega a copiar si el disc no està muntat; si no, ompliria el del sistema.

## Que t'arribi l'avís

El codi de sortida és 1 si hi ha avisos. Qualsevol eina de monitoratge el pot llegir: Zabbix amb un `UserParameter`, o el [resum per Telegram d'Ansible segur](https://diegogonzalez48.github.io/Ansible-Segur/). Que arribi
també el **«tot bé»**, un cop per setmana: si un dilluns no arriba, el que ha caigut és l'avisador.

## Comprova què has après

??? question "Per què no n'hi ha prou que srv01 enviï un correu si la còpia falla?"
    Perquè si `srv01` està apagat, sense xarxa o en mans d'algú altre, no enviarà cap correu. El silenci semblaria una bona notícia.

??? question "El vigilant ha avisat i era una migració. Què passa si no apuntes res a vist.txt?"
    Que la neteja queda aturada i el disc s'anirà omplint. És molest a propòsit: entre omplir un disc i esborrar l'única còpia bona, és millor el disc.

## Repte

Atura el rellotge de les còpies (`sudo systemctl stop copia.timer`) i digues quant trigaria el sistema a adonar-se'n. Com ho faries perquè avisés abans?
