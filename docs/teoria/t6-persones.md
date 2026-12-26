# T6 · Persones, núvol i llei

!!! abstract "En 1 minut"
    Les còpies fallen més per **persones i acords** que per discos: ningú en té l'encàrrec, tothom es pensa que ho fa un altre, o se suposa que «ja ho fa el núvol». I com que contenen dades de gent, la llei hi té coses a dir.

## Un exemple de cada dia: les plantes de l'oficina

Hi ha una planta al passadís. Tothom passa per davant, tothom veu que està pansida, i tothom pensa que la rega algú. No la rega ningú.

Les còpies són la planta del passadís. La diferència és que la planta es veu.

## Qui se n'encarrega

A la gestoria, si preguntes «qui porta les còpies?», la Núria diu «l'informàtic», i l'informàtic diu «jo ho vaig instal·lar». Cal que hi hagi **noms** per a quatre coses:

| Feina | Pregunta | A la gestoria |
| --- | --- | --- |
| **Decidir** | Què s'ha de copiar i quant podem perdre? | La Núria |
| **Fer** | Qui ho té en marxa? | L'informàtic |
| **Mirar** | Qui ho veu cada dia? | Una persona de l'oficina, amb un avís clar |
| **Provar** | Qui restaura, i ho apunta? | L'informàtic, amb algú que ho comprovi |

Qui **fa** i qui **prova** no hauria de ser la mateixa persona sola. No per desconfiança: perquè tots donem per bona la nostra feina.

I el mateix amb les baixes: el dia que plega qui portava les còpies, algú ha de saber on són, què costa mantenir-les i **quines claus coneixia**.

## «Ja ho fa el núvol»

Quan llogues un pis, el propietari respon de les canonades. Si et deixes una espelma encesa, els mobles són cosa teva. Amb el núvol passa igual:

| El proveïdor respon de… | Tu respons de… |
| --- | --- |
| Que el servei funcioni | Que algú esborri una carpeta |
| Que un disc trencat no es noti | Que un intrús entri amb la teva contrasenya |
| Els seus edificis | Quant de temps es guarda cada cosa |
| | Tenir-ho en un altre lloc, si el compte es perd |

La majoria de serveis tenen paperera i versions, i va molt bé. Però tenen **termini**, i passat el termini no hi ha a qui trucar. Els terminis concrets són a la [L9](../l09-oblidat.md).

??? info "Per anar més enllà: responsabilitat compartida segons el servei"
    | | Servidor llogat (IaaS) | Base de dades gestionada (PaaS) | Correu o ofimàtica (SaaS) |
    | --- | --- | --- | --- |
    | Maquinari | Proveïdor | Proveïdor | Proveïdor |
    | Sistema operatiu | **Tu** | Proveïdor | Proveïdor |
    | Còpia tècnica | **Tu** | Proveïdor, si l'actives i esculls els dies | Interna, no per a tu |
    | Dades, permisos i retenció | **Tu** | **Tu** | **Tu** |

    Tres detalls que es passen per alt:

    - Les còpies automàtiques d'una base gestionada solen viure al **mateix compte**, i algunes s'esborren **amb la base**. Cal exportar-ne una a un altre compte.
    - Exportar no és el mateix que restaurar. Hi ha serveis dels quals es poden treure les dades i no tornar-les a posar igual: es perden permisos, comentaris o enllaços.
    - Demana la **sortida** abans d'entrar: en quin format surten les dades, quant triguen i què costa.

## Les dades són de persones

Les còpies de la gestoria tenen sous, malalties, comptes bancaris. La llei europea de protecció de dades (el **RGPD**) hi diu, resumit:

- Has de **poder recuperar-les**. Perdre dades personals, o no poder-hi accedir, també és una fallada de seguretat.
- Has de **provar** que les mesures funcionen, regularment.
- Les has de **protegir**: la còpia mereix la mateixa cura que l'original, o més.
- **No les pots guardar per sempre** «per si de cas». Cal un termini i un motiu.
- Si hi ha una violació de seguretat amb risc per a les persones, tens **72 hores** per comunicar-ho a l'autoritat.
- Si les còpies les porta una altra empresa, cal un **contracte** que digui què pot fer amb les dades.

### El dilema: «esborreu les meves dades»

Un client marxa i demana que s'esborrin les seves dades. S'esborren del programa. I de les noranta còpies?

Obrir i modificar cada còpia és complicat i perillós: es trenca justament el que les fa fiables. La manera habitual de fer-ho té quatre passos:

1. S'esborra **ara** dels sistemes que es fan servir.
2. S'apunta la petició en una llista **a part**.
3. Les còpies **caduquen** soles en el termini previst, que ha de ser raonable.
4. Si mai se'n restaura una, es torna a passar la llista i **s'esborra una altra vegada**.

I s'explica al client amb aquestes mateixes paraules. Hi ha dades que la llei **obliga** a conservar un temps, com les fiscals: aquestes es bloquegen, no s'esborren.

!!! note "Orientació, no assessorament"
    Això és material de classe. En un cas real, ho decideix qui porta la protecció de dades de l'organització.

??? info "Per anar més enllà: el que miren les autoritats, i l'esborrament criptogràfic"
    El febrer de 2026, el Comitè Europeu de Protecció de Dades va publicar els resultats d'una acció coordinada sobre el dret de supressió, amb 32 autoritats i 764 responsables. La gestió de les **còpies de seguretat** hi surt com un dels punts problemàtics, i diverses autoritats demanaven
    criteris més concrets. Convé mirar cada curs si n'hi ha de nous.

    Una alternativa tècnica és l'**esborrament criptogràfic**: xifrar les dades de cada persona amb la seva clau, i destruir la clau en lloc de les dades. Funciona també dins de les còpies, sempre que les **claus** no siguin a la mateixa còpia. Exigeix dissenyar l'aplicació així des del
    principi, i saber del cert que no queda cap altra còpia de la clau.

    A Espanya, a més, la LOPDGDD (article 32) preveu el **bloqueig**: les dades es deixen de fer servir i es reserven per a possibles responsabilitats, fins que prescriuen. Bloquejar no és amagar una columna: cal que ningú hi accedeixi en el dia a dia.

## Altres normes que en parlen

| Norma | A qui afecta | Què demana de les còpies |
| --- | --- | --- |
| **ENS** | Administracions públiques i qui els dona servei | Còpies i procediment; des del nivell mitjà, **proves** de restauració; a l'alt, una còpia **separada** |
| **NIS2** | Sectors essencials i importants | Continuïtat: còpies, recuperació i gestió de crisis. Espanya no l'ha transposada el desembre de 2026 |
| **ISO 27001** | Qui la vol, o l'hi demanen els clients | Política de còpies i proves, amb registre |

Cap diu quina eina s'ha de fer servir. Totes demanen el mateix: que estigui **decidit, escrit, fet i provat**.

## Quan un suport es jubila

Un disc de còpies vell té tota l'empresa a dins. Esborrar els fitxers no els treu, i formatar-lo de pressa tampoc. Si anava **xifrat**, n'hi ha prou de destruir la clau; és la raó més pràctica per xifrar des del primer dia. Si no, cal esborrar-lo sencer amb una eina adequada o destruir-lo, i **apuntar-ho**.

??? info "Per anar més enllà: per què sobreescriure no val per a tot"
    En un disc magnètic, una passada completa sol ser suficient. En un **SSD**, no: el controlador reparteix les escriptures i conserva blocs de reserva que el sistema no veu. Cal l'ordre d'esborrament del mateix disc (*Sanitize* a NVMe, *Secure Erase* a SATA) o que hagi anat xifrat des
    del començament. La referència és la NIST SP 800-88, que distingeix netejar, purgar i destruir segons qui podria intentar recuperar-ho.

??? question "Preguntes de repàs"
    1. Per què qui fa les còpies no hauria de ser l'únic que les prova?
    2. Un empleat enfadat buida la carpeta compartida i la paperera. De qui és el problema, segons la taula del núvol?
    3. Escriu, en tres frases i sense tecnicismes, què li dius a un client que demana que esborris les seves dades «de tot arreu».
    4. Quin avantatge té haver xifrat un disc el dia que es llença?
    5. *(Més difícil)* Una empresa guarda còpies mensuals de fa dotze anys «perquè l'espai és barat». Dona dos arguments en contra i digues quan podria estar justificat.

    ??? success "Respostes"
        1. Perquè donem per bo el que hem fet, i perquè si falta aquesta persona ningú sabrà restaurar.
        2. De l'empresa. El proveïdor ha fet el que li han demanat. Hi pot haver un termini per recuperar-ho, i corre.
        3. Han de sortir tres idees: ja no les fem servir, les còpies caduquen el dia tal, i si n'haguéssim de recuperar una les tornaríem a esborrar. Si n'hi ha que la llei obliga a guardar, també s'ha de dir.
        4. Que n'hi ha prou de destruir la clau.
        5. En contra: són dades de persones sense motiu per conservar-les, i si algú entra s'emporta dotze anys en lloc d'un. A més, potser ja ningú les pot obrir. Justificat, si una norma o un contracte ho exigeix, i llavors només per a aquelles dades.
