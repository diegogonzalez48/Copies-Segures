# L0 · Què és una còpia (i què no)

!!! abstract "En 1 minut"
    Una còpia de seguretat et torna **a un moment anterior** i **sobreviu** al que ha espatllat l'original. Si falla una de les dues condicions, no és una còpia.

## La prova de les dues preguntes

1. Si ara esborro un fitxer, demà encara el podré recuperar?
2. Si l'equip crema, o hi entra algú, la còpia continua existint?

| Què tens | Torna enrere? | Sobreviu? | Per a què serveix de veritat |
| --- | --- | --- | --- |
| **RAID** | No | No | Que un disc mort no aturi el servei |
| **Carpeta sincronitzada** (OneDrive, Drive) | Uns dies, amb la paperera o les versions | A mitges | Treballar des de diversos llocs |
| **`rsync --delete` cada nit** | No: copia també l'error | Si és en un altre equip | Tenir un mirall |
| **Rèplica** d'una base de dades | No: el `DELETE` hi arriba en mil·lisegons | Sí | Continuar si cau un servidor |
| **Instantània** al mateix disc | Sí | **No** | Desfer una actualització |
| **Còpia de seguretat** | **Sí** | **Sí** | Tornar a començar |

No sobra res de la taula: cada peça resol un problema diferent. L'error és pensar que una altra peça fa de còpia.

## Contra què et protegeixes

| Desastre | Què et salva |
| --- | --- |
| Algú esborra una carpeta | Qualsevol còpia amb història |
| Mor un disc | RAID, o la còpia |
| Un error que ningú no nota en tres setmanes | Una còpia de **fa més de tres setmanes** |
| Incendi, robatori, inundació | Una còpia **en un altre lloc** |
| Un intrús amb permisos d'administrador | Una còpia que **ni l'administrador** no pugui esborrar |

El darrer cas ha canviat les regles: qui entra per demanar un rescat busca **primer** les còpies.

## La regla 3-2-1-1-0

| Xifra | Vol dir | Al curs |
| --- | --- | --- |
| **3** | Tres exemplars, comptant l'original | `srv01`, `copies01` i el disc extern |
| **2** | En dos suports diferents | Servidor i disc extern |
| **1** | Un fora de l'edifici | El disc, a un altre lloc |
| **1** | Un que no es pugui modificar, o desconnectat | `copies01` només deixa afegir; el disc està desendollat |
| **0** | Zero errors quan es restaura | [Lab 4](labs/lab4-simulacre.md) |

## Comprova què has après

??? question "La gestoria té RAID 1 i sincronitza la carpeta amb el núvol. Quantes còpies té?"
    Cap. El RAID mor amb l'equip i la sincronització s'emporta els errors. La paperera del núvol dona uns dies de marge, però no és un pla.

??? question "Un virus ha espatllat fitxers a poc a poc durant un mes, i guardes 14 dies de còpies. Què passa?"
    Que totes les còpies que tens ja són dolentes. Per això es guarden també algunes setmanals i mensuals.

??? question "Una instantània de Proxmox és una còpia?"
    No: viu al mateix disc que la màquina. És perfecta per desfer una actualització d'aquesta tarda.

## Repte

Fes la taula de les dues preguntes amb les **teves** coses: el mòbil, les fotos, els treballs de classe, el GitHub. Què perdries avui per sempre?
