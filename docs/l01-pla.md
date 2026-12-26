# L1 · El pla

!!! abstract "En 1 minut"
    Abans de triar cap programa cal respondre tres preguntes: **quant puc perdre**, **quant puc trigar** i **què va primer**. Les dues primeres les respon l'empresa, no l'informàtic.

## Dues xifres

```text
   última còpia            desastre                      torna a funcionar
        │◄──────  RPO  ──────►│◄──────────  RTO  ──────────►│
        │     feina perduda   │        temps aturats        │
```

| | Pregunta per al client | Què la millora |
| --- | --- | --- |
| **RPO** | «Si perds la feina de les últimes X hores, quant et costa refer-la?» | Copiar més sovint |
| **RTO** | «Quant pots estar tancat abans de tenir un problema greu?» | Restaurar més de pressa, i haver-ho assajat |

Una còpia cada nit vol dir un RPO de **fins a 24 hores**. Si la botiga no pot perdre més de 4 hores de comandes, la còpia nocturna no serveix, per bona que sigui.

## Què va primer

Un servei no arrenca si no hi és el que necessita. L'ordre surt de les **dependències**, no de la importància:

```text
tallafocs ──► copies01 ──┬──► base de dades ──► web
         └──► domini  ───┴──► fitxers
```

!!! warning "La trampa del cercle"
    Les còpies del domini són en un NAS. Per entrar al NAS cal un usuari del domini. El domini ha caigut. **Ja no pots obrir les còpies.** És un error real i freqüent: `copies01` ha de tenir els seus propis
    comptes, fora del domini.

## Fes-ho calcular

El pla és un full amb una fila per sistema:

```text title="exemples/pla/pla.csv"
--8<-- "exemples/pla/pla.csv"
```

```bash
python3 exemples/pla/pla.py exemples/pla/pla.csv --avui 2026-12-26
```

```text
   sistema       comença   a punt     RTO
 1 tallafocs        0h00     0h20      1h
 2 copies01         0h20     1h05      2h
 3 domini           1h05     2h35      4h
 4 base-dades       2h35     3h05      4h
 5 web              3h05     3h25      5h
 6 fitxers          3h25     4h25      8h

AVÍS  copies01: 2 còpies, i en calen 3
AVÍS  base-dades: es copia cada 24 h i només es poden perdre 4 h
AVÍS  web: cap còpia fora de línia o immutable
AVÍS  web: no s'ha restaurat mai
4 avisos
```

El programa suposa que hi ha **una sola persona** restaurant. Els minuts de `restaurar_min` no s'inventen: es cronometren.

??? example "pla.py"
    ```python title="exemples/pla/pla.py"
    --8<-- "exemples/pla/pla.py"
    ```

## Quant s'ha de guardar

| Què | Quant (proposta) | Per què |
| --- | --- | --- |
| Diàries | 14 dies | L'error que es veu de seguida |
| Setmanals | 2 mesos | El que ningú no nota fins a final de mes |
| Mensuals | 1 any | El que surt en tancar l'exercici |

Més temps no sempre és millor: si hi ha **dades personals**, guardar-les sense motiu és un incompliment. El termini s'escriu i es justifica ([L9](l09-oblidat.md)).

## Errors típics

| Error | Conseqüència |
| --- | --- |
| «Ho copiem tot» sense llista | Es copien pel·lícules i es descuida la base de dades |
| Posar RTO d'1 hora a tot | Ningú no ho pot complir i el pla deixa de tenir valor |
| El pla és al servidor que ha caigut | S'ha de tenir **imprès** |

## Comprova què has après

??? question "El client diu: «no puc perdre res i no puc parar mai». Què li contestes?"
    Amb un preu. Zero pèrdues vol dir una rèplica síncrona, i zero parades, dos de cada cosa. Quan veu el cost, sol sortir una xifra raonable. I tot i així continuarà necessitant còpies.

??? question "A la sortida d'exemple, per què el web va abans que els fitxers?"
    Quan la base de dades és a punt, els dos es poden restaurar. El web té un RTO de 5 hores i els fitxers, de 8: va primer qui té menys marge.

## Repte

Canvia `restaurar_min` del domini a 200 i torna a executar el programa. Què deixa d'arribar a temps? Proposa **dues** maneres de resoldre-ho que no siguin «anar més de pressa».

??? success "Solució"
    Fan tard tres sistemes: el domini (4h25, de 4 h), la base de dades (4h55, de 4 h) i el web (5h15, de 5 h). Es pot tenir un segon controlador de domini (i no caldrà restaurar-lo), afegir una segona persona que faci `copies01` en paral·lel, o renegociar l'RTO.
