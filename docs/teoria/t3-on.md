# T3 · On es guarden

!!! abstract "En 1 minut"
    La pregunta útil no és «quantes còpies tinc?», sinó «**quantes en quedarien** després d'aquest desastre?». La regla 3-2-1-1-0 és una manera de recordar-ho.

## Un exemple de cada dia: les claus de recanvi

Has fet una còpia de les claus de casa. On la guardes? Si és al mateix clauer, el dia que perds el clauer perds les dues. Si la té la veïna, estàs salvat… mentre la veïna no se'n vagi de vacances. Si en té una la veïna i una altra la teva germana, dorms tranquil.

No és una qüestió de **nombre**. És que no es perdin **alhora**.

## La regla, xifra per xifra

| | Vol dir | De què et salva |
| --- | --- | --- |
| **3** exemplars | L'original i dues còpies més | Que una estigui malament just quan la necessites |
| **2** suports diferents | Per exemple, un servidor i un disc | Un defecte que afecti tots els aparells iguals |
| **1** fora | En un altre edifici | Foc, aigua, robatori |
| **1** intocable | Desconnectada, o que ningú no pugui modificar | Un intrús, o un administrador que s'equivoca |
| **0** errors | En **restaurar-la**, no en fer-la | Descobrir-ho massa tard |

L'antiga regla era 3-2-1. Els dos últims números s'hi han afegit perquè ha canviat l'enemic: abans era l'atzar, i ara també hi ha **algú que hi pensa**.

## La gestoria, amb la regla a la mà

| Desastre | Disc sempre endollat | + disc que s'emporta cada divendres | + còpia fora que només deixa afegir |
| --- | --- | --- | --- |
| Fitxer esborrat | Bé | Bé | Bé |
| Servidor cremat | Bé | Bé | Bé |
| Incendi | **Tot perdut** | Perd una setmana | Perd un dia |
| Intrús | **Tot perdut** | Perd una setmana | Perd un dia |

El disc de divendres costa molt poc i canvia completament la segona meitat de la taula. Té un defecte: **depèn que algú se'n recordi**.

## Els suports

| Suport | A favor | En contra |
| --- | --- | --- |
| **Disc extern** | Barat, ràpid, es pot desendollar | Cau, es perd, s'oblida endollat |
| **Servidor de còpies** | Automàtic, sempre a punt | Està connectat: cal protegir-lo bé |
| **Núvol** | Ja és fora | Lent per tornar-ho tot; quota mensual; depèn d'un compte |
| **Cinta** | Barata per a molt volum, desconnectada per naturalesa | Cal un aparell car i disciplina |
| **Llapis USB** | És al calaix | Precisament: és al calaix, sense xifrar, i es perd |

Cap és perfecte, i per això se'n combinen dos.

??? info "Per anar més enllà: les dades es degraden soles"
    Un suport no és una pedra. Els discos tenen sectors que deixen de llegir-se, i la memòria flaix (SSD, USB) perd càrrega si passa molt temps **sense alimentació**, més de pressa amb la calor i el desgast. Un SSD no és un bon suport d'arxiu en un calaix.

    El més perillós és l'error **silenciós**: el fitxer hi és, s'obre, i té un bit canviat. Contra això:

    - **Resums criptogràfics** desats amb les dades. restic, ZFS i PBS ho fan.
    - ***Scrub* o verificació periòdica**: llegir-ho tot i comparar-ho. Cal programar-ho; la majoria de sistemes no ho fan sols.
    - Un **segon exemplar** des d'on reparar. Detectar sense poder reparar només serveix per saber-ho.
    - **Migrar** cada pocs anys. Un arxiu és una feina, no un lloc.

    I guarda també amb què es llegeix: un disc perfecte amb un format que ja no obre cap programa tampoc no és una còpia.

??? info "Per anar més enllà: què vol dir «immutable»"
    Hi ha graons, i convé preguntar sempre **qui** se'l pot saltar:

    | Graó | Qui la pot esborrar |
    | --- | --- |
    | Carpeta amb permisos | Qualsevol administrador de la màquina |
    | Servidor que només deixa **afegir** | Només qui controli el servidor de còpies |
    | Instantànies al magatzem | L'administrador del magatzem |
    | S3 *Object Lock*, mode **governança** | Qui tingui un permís especial |
    | S3 *Object Lock*, mode **compliment** | Ningú fins que venç el termini, ni el compte arrel. Tancar el compte sí que l'elimina |
    | Disc **desendollat** | Qui hi arribi amb les mans |

    El mode de compliment també és un risc: si t'equivoques i poses deu anys, pagaràs deu anys. I si hi ha dades personals que has d'esborrar, tampoc no podràs.

??? info "Per anar més enllà: la independència, amb números"
    Si una còpia falla amb probabilitat *p* i les fallades són **independents**, que fallin totes tres té probabilitat *p*³. Amb *p* = 5 %, són 125 entre un milió.

    Aquest càlcul és el que es ven, i gairebé mai es compleix. Tres còpies al mateix edifici comparteixen el foc; tres discos del mateix lot, el defecte de fàbrica; tres sistemes amb la mateixa contrasenya, l'intrús. La probabilitat conjunta la mana **la causa comuna**, no el
    producte. La regla 3-2-1-1-0 és, en el fons, una llista de causes comunes que cal trencar: aparell, tipus de suport, lloc i **administrador**.

??? question "Preguntes de repàs"
    1. Tens el treball a l'ordinador, en un USB a la motxilla de l'ordinador i al núvol. Quantes còpies queden si et roben la motxilla?
    2. Per què el quart número de la regla no hi era fa vint anys?
    3. Quin és el punt feble del disc que la Núria s'emporta els divendres?
    4. Busca una causa que destrueixi alhora un servidor i la seva còpia en un altre edifici.
    5. *(Més difícil)* Un proveïdor diu que les teves còpies són «immutables». Escriu les tres preguntes que li faries.

    ??? success "Respostes"
        1. Una: la del núvol. L'USB i l'ordinador es perden junts.
        2. Perquè llavors les còpies es perdien per accident. Ara hi ha qui les busca expressament.
        3. Que depèn d'una persona. Les vacances, un divendres amb pressa… I si el disc no va xifrat, el risc és perdre'l pel carrer.
        4. La mateixa contrasenya d'administrador als dos llocs. També una actualització dolenta, o deixar de pagar el proveïdor de tots dos.
        5. Qui les pot esborrar abans del termini, inclosos vosaltres? Què passa si tanquem o ens roben el compte? Ho puc comprovar jo?
