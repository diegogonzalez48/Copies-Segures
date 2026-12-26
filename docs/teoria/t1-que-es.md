# T1 · Què és una còpia de seguretat

!!! abstract "En 1 minut"
    Una còpia de seguretat és una **fotografia del passat**, guardada **lluny** de l'original. Tenir les dades en dos llocs alhora no n'hi ha prou: si l'error arriba als dos, no tens cap còpia, tens l'error dues vegades.

## Un exemple de cada dia: el mirall i l'àlbum

Mira't al mirall: hi ha «dos» tu. Si et taques la camisa, el mirall també. Ara obre un àlbum de fotos: allà hi ets fa cinc anys, amb la camisa neta, i res del que facis avui ho canviarà.

Moltes solucions que venen com a «còpia» són **miralls**. Són útils, i molt. Però quan algú esborra per error la carpeta de nòmines, el mirall l'esborra també, de seguida i amb tota la fidelitat del món.

## Les dues condicions

Una còpia de seguretat ha de complir **totes dues**:

1. **Torna enrere.** Hi ha versions d'altres dies.
2. **Sobreviu.** El que ha destruït l'original no la pot destruir a ella.

A la gestoria de la Núria:

| El que té | Torna enrere? | Sobreviu a… |
| --- | --- | --- |
| Dos discos iguals dins del servidor (RAID) | No | Un disc trencat, i prou |
| Carpeta compartida al núvol | Uns dies | Un incendi. No a un error que ningú no nota |
| Disc extern, sempre endollat | Sí | Un servidor avariat. No al foc, al robatori ni a un intrús |
| El mateix disc, desendollat i a casa seva | **Sí** | **Gairebé a tot** |

Cap fila no és inútil. La pregunta no és «quina és bona?», sinó «**quin problema** resol cadascuna?».

??? info "Per anar més enllà: per què el RAID i la rèplica no compten"
    El **RAID** i les **rèpliques** resolen la *disponibilitat*: que el servei continuï. La còpia resol la *recuperabilitat*: que es pugui tornar. Són eixos independents, i per això no se substitueixen.

    - Un RAID propaga cada escriptura, bona o dolenta, en el mateix instant. També propaga la d'un programa que ho xifra tot.
    - Una rèplica síncrona té pèrdua zero davant d'una avaria, i pèrdua **total** davant d'un `DELETE` equivocat.
    - Una rèplica **amb retard** (per exemple, d'una hora) és un cas intermedi interessant: dona una finestra per aturar-la. No substitueix la història.
    - Les **instantànies** (ZFS, LVM, hipervisor) sí que tornen enrere, però comparteixen el disc. Esdevenen còpia quan s'**envien** a un altre equip.

## De què ens protegim

Quan es pensa en còpies es pensa en incendis. A la vida real, el més habitual és més avorrit:

| Causa | Exemple a la gestoria |
| --- | --- |
| **Una persona s'equivoca** | S'esborra la carpeta del 2025 pensant que era una altra |
| **Un aparell es mor** | El servidor té vuit anys |
| **Un programa falla** | Una actualització deixa la base de dades a mitges |
| **Algú ho fa expressament** | Un intrús, o una persona enfadada que plega |
| **El lloc desapareix** | Aigua, foc, robatori |
| **El proveïdor tanca o et bloqueja** | El compte del núvol, suspès per una factura impagada |

Cada causa demana una cosa diferent. Per a la primera cal **història**. Per a la quarta, una còpia que l'atacant **no pugui tocar**. Per a la cinquena, **distància**.

## Què s'ha de copiar

La temptació és «tot». És millor preguntar: **què no podria tornar a fer?**

- **Insubstituïble**: les dades. Contractes, fotos, comptabilitat, correu.
- **Es pot refer, però costa dies**: la configuració. Com estava muntat el programa, els permisos, les regles de la xarxa. És el que s'oblida.
- **Es torna a baixar**: el sistema i els programes. Copiar-los no fa mal i estalvia temps.

I una quarta cosa que no és cap fitxer: **el que sap una sola persona**. Si l'informàtic de la Núria és l'únic que sap com encendre-ho tot, aquest coneixement també necessita una còpia. En paper.

## Completa, incremental, diferencial

Copiar-ho tot cada nit és senzill i ocupa molt. Per això hi ha tres estratègies clàssiques. Imagina que copies a mà una llibreta:

| Tipus | Cada nit copies… | Per tornar-la a tenir necessites… |
| --- | --- | --- |
| **Completa** | Tota la llibreta | Una còpia |
| **Incremental** | Les pàgines que han canviat **des d'ahir** | La completa i **totes** les nits posteriors |
| **Diferencial** | Les pàgines que han canviat **des de l'última completa** | La completa i **una** nit |

La incremental és la més ràpida de fer i la més delicada de refer: si falta una nit pel mig, les següents no serveixen.

??? info "Per anar més enllà: la cadena, amb números"
    Suposem, per calcular, que cada peça té un 1 % de probabilitat de ser il·legible, i que les fallades són independents. Una restauració des de la completa i *n* incrementals necessita *n* + 1 peces bones:

    | Incrementals des de la completa | Probabilitat que la restauració falli |
    | --- | --- |
    | 7 | 7,7 % |
    | 30 | 26,8 % |
    | 90 | 59,9 % |

    És 1 − 0,99ⁿ⁺¹. L'1 % és inventat; el que importa és la **forma**: el risc creix amb la llargada. Per això es fa una completa cada setmana, i es **verifica** cada peça.

??? info "Per anar més enllà: la deduplicació trenca aquest esquema"
    Les eines actuals (restic, Borg, Proxmox Backup Server) no pensen en fitxers, sinó en **trossos** identificats pel seu resum criptogràfic. Si un tros ja hi és, no es torna a desar. Cada còpia és una llista de trossos, o sigui, **completa** i barata alhora.

    El truc és on es talla. Tallar cada 4 MiB sembla lògic, però si s'afegeix **un byte al principi** tot es desplaça. Ho hem mesurat amb un fitxer de 200 MiB a l'atzar:

    | Manera de tallar | Trossos nous després d'afegir un byte al principi |
    | --- | --- |
    | Blocs fixos de 4 MiB | 51 de 51 (tot) |
    | Segons el **contingut** (restic) | 4,1 MiB dels 200 |

    El tall segons el contingut fa passar una finestra petita per sobre de les dades i talla allà on el resultat compleix una condició. Com que la condició depèn només dels bytes veïns, després del canvi els talls **tornen a caure al mateix lloc**.

    El preu: si es fa malbé un tros que comparteixen cent còpies, falla a totes cent. Deduplicar fa encara més necessari **verificar** i tenir un **segon repositori**.

??? question "Preguntes de repàs"
    1. Explica a algú que no és d'informàtica per què la carpeta sincronitzada no és una còpia, sense fer servir la paraula «sincronitzar».
    2. La Núria té el disc extern sempre endollat. Digues un desastre del qual la salva i dos dels quals no.
    3. Dimecres falla el servidor. Hi ha una completa del diumenge i còpies de dilluns i dimarts. Què necessites si són incrementals? I si són diferencials?
    4. Què hi ha a casa teva que només sàpiga fer funcionar una persona?
    5. *(Més difícil)* Una rèplica de la base de dades va amb una hora de retard a propòsit. De què et salva i de què no?

    ??? success "Respostes"
        1. Una idea: «és com un mirall: si em taco, ell també».
        2. La salva d'un servidor avariat o d'un fitxer esborrat. No la salva d'un incendi, d'un robatori ni d'un intrús que arriba al servidor.
        3. Incrementals: diumenge, dilluns i dimarts, totes tres. Diferencials: diumenge i dimarts.
        4. Resposta personal. Si no hi ha res, busca-ho millor.
        5. Et salva d'un error que algú detecta abans d'una hora. No et salva d'un que es descobreix l'endemà, ni de qui controli les dues màquines.
