# T4 · Qui vol les teves còpies

!!! abstract "En 1 minut"
    Qui xifra una empresa per demanar diners sap que, si té còpies, no pagarà. Per això les busca **abans** de fer soroll. La defensa és senzilla de dir: la mateixa clau **no pot** obrir les dades i destruir les còpies.

## Un exemple de cada dia: el lladre i la gossa

Un lladre que es prepara no comença pel calaix de les joies. Primer s'assegura que la gossa no bordi i que ningú pugui trucar. Només després obre el calaix.

Amb les empreses passa igual. El dia que apareix la nota de rescat **no** és el primer dia de l'atac: és l'últim. Abans hi ha hagut dies de mirar, trobar contrasenyes i localitzar les còpies.

## Què és el *ransomware*

Un programa que **xifra** les dades de la víctima i demana diners per la clau. Des de fa uns anys, sovint hi ha una segona amenaça: abans de xifrar-les **se les han endut**, i diuen que les publicaran.

!!! warning "Les còpies resolen la primera amenaça, no la segona"
    Amb bones còpies pots tornar a treballar sense pagar. Però si s'han endut les nòmines de dos-cents clients, ja són fora. Contra això no hi ha còpia que hi valgui: cal evitar que entrin, i saber a qui s'ha d'avisar ([T6](t6-persones.md)).

A l'enquesta de Sophos de 2026, feta a organitzacions atacades, un **66 %** de les que van patir xifratge van recuperar les dades de les còpies, i un **48 %** van pagar. Sumen més de 100 perquè algunes van fer les dues coses. Ve d'una empresa que ven seguretat: serveix d'orientació, no de llei.

## I si paguem?

- Tractes amb delinqüents: **cap garantia** que la clau funcioni, ni que esborrin el que s'han endut.
- Encara que funcioni, desxifrar-ho tot també pot trigar dies.
- El camí pel qual van entrar **continua obert**.
- Pagar finança el següent atac, i pot portar problemes legals.

La recomanació habitual de la policia i dels centres de resposta és no pagar i denunciar. Però per poder dir que **no**, cal tenir una alternativa: una còpia que funcioni.

## La idea clau: separar les claus

A la gestoria, l'informàtic entra a tot amb un sol usuari. És còmode. Per a un intrús, també: **una contrasenya, i ho té tot**.

| Pregunta | Si la resposta és sí… |
| --- | --- |
| Qui administra el servidor pot esborrar les còpies? | L'intrús també podrà |
| El lloc de les còpies fa servir els mateixos usuaris que l'oficina? | Una sola contrasenya robada obre els dos |
| El disc de còpies surt com una unitat més a l'ordinador? | Qualsevol programa hi pot escriure |
| Se sap si algú esborra una còpia? Qui rebria l'avís? | Si no ho rep ningú, no ho sabràs |

La solució no és una contrasenya més llarga: és que siguin **dues portes diferents**, amb dues claus, i que una només es pugui obrir en un sentit. Com una bústia: tothom hi pot tirar cartes i ningú les pot treure pel forat.

??? info "Per anar més enllà: qui estira i qui empeny"
    | Model | Qui té les credencials | Si cau el servidor de producció | Si cau el de còpies |
    | --- | --- | --- | --- |
    | **Empènyer** (*push*) | Producció, amb permís d'escriptura | Pot destruir les còpies, **si no** és de només afegir | Té dades, si no van xifrades al client |
    | **Estirar** (*pull*) | El de còpies, amb permís de lectura | No arriba a les còpies | Té accés de lectura a **tots** els servidors |

    Cap guanya sempre. *Push* amb només-afegir i xifratge al client dona poc poder a les dues bandes, i és el del curs. *Pull* va molt bé per al **segon** nivell: el magatzem remot estira del primer, i el primer no té cap clau del remot.

    Només-afegir té forats coneguts: es poden afegir còpies falses, omplir el disc i llegir la pròpia història. El primer es mitiga amb neteja per dates; el segon, amb quotes i avisos; el tercer, canviant tots els secrets que hi havia a les còpies.

## Xifrar les còpies

Una còpia té **tot** el que té l'empresa, en un sol paquet, còmode d'endur-se. Si es perd el disc de la Núria al metro i no va xifrat, s'han perdut les nòmines de dos-cents clients.

El xifratge ho evita i crea un problema nou: **si perds la clau, perds la còpia**. No hi ha botó de «he oblidat la contrasenya». Això és bo, i obliga a decidir on es guarda la clau:

- Mai **només** al servidor que es copia. El dia que la necessites, no existeix.
- Mai **dins** de la mateixa còpia. És tancar les claus dins del cotxe.
- Un exemplar **en paper**, en un sobre, en un altre edifici. És antic i funciona sense electricitat.
- Que ho sàpiguen **dues persones**. Una pot estar de viatge, malalta o enfadada.

??? info "Per anar més enllà: la clau que obre la clau"
    Gairebé cap eina xifra les dades amb la teva contrasenya. Xifra amb una **clau mestra** a l'atzar i desa aquesta clau, xifrada amb la contrasenya. A restic es pot veure. Aquest és un fitxer de clau real, amb els valors llargs retallats:

    ```json
    {"kdf": "scrypt", "N": 32768, "r": 8, "p": 6, "salt": "kPW2sJAjmDkJK7WW…", "data": "ABCJCiEt9TZDJwOT…"}
    ```

    `scrypt` és lent i gasta memòria **a propòsit**, perquè provar contrasenyes surti car. `data` és la clau mestra, xifrada.

    - **Avantatge**: hi pot haver diverses contrasenyes, i canviar-ne una no obliga a tornar a xifrar res.
    - **Límit**: treure una contrasenya no canvia la clau mestra. Qui ja la va llegir la continua tenint. Després d'un incident cal un **repositori nou**.
    - Qui fa la còpia ha de poder xifrar i, amb xifratge simètric, també pot desxifrar. Hi ha dissenys amb clau **pública** que permeten escriure sense poder llegir, a canvi de perdre part de la deduplicació.
    - Per repartir la custòdia sense confiar en ningú, existeix el **repartiment de Shamir**: la clau es divideix en, per exemple, cinc parts i en calen tres.

## Els senyals

Una còpia també **explica coses**. Si cada nit canvien un 5 % dels fitxers i avui un 100 %, algú està xifrant, o has fet una migració. Si la còpia pesa la meitat, falta alguna cosa. Mirar aquests números cada matí costa un minut i de vegades avisa abans que la nota de rescat.

??? question "Preguntes de repàs"
    1. Per què un atacant perd temps buscant les còpies en lloc de xifrar de seguida?
    2. La gestoria té còpies perfectes i restaura en un dia. Li han robat dades. Quin problema li queda?
    3. Explica amb una bústia què vol dir «només afegir».
    4. La clau de les còpies només és al gestor de contrasenyes, que és al servidor. Què passarà?
    5. *(Més difícil)* L'informàtic que va plegar coneixia la contrasenya del repositori. N'hi ha prou de canviar-la?

    ??? success "Respostes"
        1. Perquè si la víctima té còpies, no pagarà. És la part que dona valor a tot l'atac.
        2. La publicació de les dades: avisar l'autoritat i, si cal, els clients. La còpia no ho arregla.
        3. Tothom pot tirar-hi una carta; ningú pot treure ni canviar les que ja hi ha des del carrer. Només qui té la clau de la bústia.
        4. El cercle: per restaurar el servidor cal la clau, i per tenir la clau cal el servidor.
        5. Depèn. Si només coneixia la contrasenya i no té accés al repositori, canviar-la ajuda. Si el va poder copiar, o en va treure la clau mestra, cal un repositori nou.
