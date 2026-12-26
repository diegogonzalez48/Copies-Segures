# L9 · El que tothom oblida

!!! abstract "En 1 minut"
    Tens les dades, però no la configuració del tallafocs, ni el certificat, ni la llicència, ni el telèfon del proveïdor. Aquesta lliçó és la llista del que falta sempre, més el núvol i el que demana la normativa.

## La llista

| Què | Com es copia | Compte amb |
| --- | --- | --- |
| Tallafocs OPNsense | `config.xml` xifrat ([L3 d'OPNsense segur](https://diegogonzalez48.github.io/OPNsense-Segur/l03-copies/)) | Porta totes les claus |
| Commutadors i encaminadors | `copy running-config` cap a un servidor SFTP | Contrasenyes dins del fitxer |
| Certificats i CA pròpia | La clau de la CA, **fora de línia** | Sense ella, s'han de tornar a repartir tots |
| Keycloak | [L6 d'Identitat segura](https://diegogonzalez48.github.io/Identitat-Segura/l06-manteniment/) | Exportar el regne no és una còpia |
| Hipervisor | `/etc/pve` i la llista de xarxes i discos | No va dins de cap còpia de màquina virtual |
| Volums de Docker i el `compose.yaml` | Bolcat de la base, i el fitxer a Git | La imatge es torna a baixar; el volum, no |
| Zona DNS pública i registrador | Exporta-la i apunta qui hi entra | Si perds el compte, perds el correu |
| Llicències, contractes, telèfons | **En paper**, amb el pla | Ho necessitaràs sense ordinador |

## El núvol també s'ha de copiar

El proveïdor garanteix que el **servei** funciona. Les **dades** que esborra un usuari o un intrús són cosa teva.

| Servei | Marge que dona | Després |
| --- | --- | --- |
| Google Workspace: Drive | 25 dies des que es buida la paperera | No es pot recuperar |
| Google Workspace: compte esborrat | 20 dies | No es pot recuperar |
| Microsoft 365: punts de restauració inclosos | 14 dies | Cal Microsoft 365 Backup (de pagament, un any) o una altra eina |

Consultat el desembre de 2026; comprova-ho cada curs. Per al que importi de veritat, cal una còpia **fora** del mateix proveïdor i amb un altre compte.

## Què demana la normativa

| Norma | Què diu, resumit |
| --- | --- |
| **RGPD**, art. 32 | Capacitat de restaurar les dades personals de pressa després d'un incident, i provar-ho regularment |
| **RGPD**, art. 33 | Perdre l'accés a dades personals també pot ser una **violació de seguretat**: 72 hores per notificar-la si hi ha risc |
| **ENS**, mesura mp.info.6 | Nivell baix: còpies i procediment escrit. Mitjà: a més, **proves regulars** de restauració. Alt: a més, una còpia **separada en un altre lloc** |
| **NIS2**, art. 21 | Continuïtat, amb gestió de còpies i recuperació. Espanya **no l'ha transposada** el desembre de 2026 |

!!! question "Algú demana que esborris les seves dades. També de les còpies?"
    No s'obre cada còpia per treure-hi una persona. Es treu dels sistemes en ús, es deixa que les còpies caduquin en el termini previst i, si se'n restaura una, **es torna a esborrar**. Cal tenir apuntat qui ho ha
    demanat. Consulta-ho amb qui porta la protecció de dades: això és orientació de classe, no assessorament legal.

## Comprova què has après

??? question "Tens còpia de tot, però el tallafocs s'ha cremat i ningú no recorda les regles. Què passa amb l'RTO?"
    Que comença a comptar des de zero: sense tallafocs no hi ha xarxa, i sense xarxa no pots restaurar res. Per això és el primer del pla.

??? question "Els documents són a Drive. L'empresa ja té còpia?"
    No. Té 25 dies de marge després de buidar la paperera, sempre que algú se n'adoni.

## Repte

Agafa la taula de dalt i marca, per a l'`empresa.lab` del teu projecte de 0379, què està copiat **avui**. Tria els tres forats pitjors i posa'ls al pla.
