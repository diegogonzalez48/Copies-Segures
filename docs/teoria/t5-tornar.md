# T5 · Tornar a començar

!!! abstract "En 1 minut"
    Ningú vol fer còpies. El que volem és **restaurar**. Una còpia que no s'ha restaurat mai és una esperança, i les esperances no tenen RTO.

## Un exemple de cada dia: el simulacre d'incendi

A l'escola, un cop l'any sona l'alarma i tothom surt al pati. Sembla una pèrdua de temps. Però així es descobreix que la porta del darrere està tancada amb clau, que ningú sabia qui comptava els alumnes i que es triga onze minuts i no quatre.

Descobrir-ho **aquell dia** és un èxit. Descobrir-ho amb fum és una altra cosa.

## Per què fallen les còpies que «funcionaven»

La Núria veu cada matí un correu que diu «còpia correcta». Maneres en què pot ser mentida:

| El que passa | Per què ningú ho nota |
| --- | --- |
| Es copia una carpeta que ja no es fa servir | El programa fa el que li van dir fa tres anys |
| El fitxer hi és, i és buit | El correu mira si el programa ha acabat, no què ha desat |
| La base de dades es va copiar a mig escriure | Es veu en obrir-la |
| Falta la contrasenya | Només es demana en restaurar |
| El programa per obrir-la ja no existeix | Van canviar de versió |
| Fa dos mesos que no arriba cap correu | El silenci no crida l'atenció |

La darrera és la més traïdora: ens fixem en les **males notícies** i no en les que **falten**.

## Quatre graons de prova

| Graó | Què es fa | Què demostra | Cada quant (proposta) |
| --- | --- | --- | --- |
| 1 | Mirar que hi ha còpia d'ahir i la mida és raonable | Que s'ha fet | Cada dia, automàtic |
| 2 | Tornar **un fitxer** i obrir-lo | Que es pot llegir i tens la clau | Cada mes |
| 3 | Tornar **un sistema sencer** en un lloc a part | Que arrenca i les dades quadren | Cada trimestre |
| 4 | Fer veure que **no queda res** | Que l'equip sap què fer, i quant triga | Cada any |

Cada graó troba errors que l'anterior no veu. La majoria d'empreses es queda al primer.

??? info "Per anar més enllà: dades coherents"
    Copiar els fitxers d'un programa en marxa és com fotografiar gent movent-se. Hi ha tres qualitats:

    | Coherència | Com s'aconsegueix | En restaurar |
    | --- | --- | --- |
    | **Cap** | Copiar fitxer per fitxer mentre s'escriu | Una barreja de moments. Pot no obrir-se |
    | **De tall de corrent** (*crash-consistent*) | Instantània de tot el disc en un sol instant | Com si haguessis estirat el cable. Una base de dades seriosa ho repara amb el seu diari |
    | **D'aplicació** | S'avisa el programa: bolcat, VSS a Windows, agent de l'hipervisor | Neta |

    La segona sol funcionar i no s'ha de donar per feta: només val si **tots** els discos de la base es capturen en el mateix instant. Si les dades són en un volum i el diari en un altre, amb instantànies separades, es perd la garantia.

    I hi ha una coherència que cap eina dona: la que hi ha **entre sistemes**. Si la base és de les 2:00 i els fitxers de les 2:40, hi haurà factures sense fitxer o fitxers sense factura. Cal saber-ho i tenir una comprovació per trobar-los.

## L'ordre

Tornar-ho a engegar té un ordre, com vestir-se: els mitjons abans que les sabates. Surt de preguntar, per a cada cosa, **què necessita per funcionar**.

```text
electricitat i xarxa → on són les còpies → els usuaris → les dades → els programes → les persones
```

Dues trampes molt habituals:

- **El cercle.** Per obrir la còpia cal una contrasenya que és dins de la còpia.
- **El paper que no hi és.** El pla és un document… al servidor que ha caigut. S'ha de tenir **imprès**.

## El dia que passa

1. **Parar i respirar.** Els pitjors errors es fan els primers deu minuts.
2. **Que no vagi a més.** Desconnectar de la xarxa, aturar les còpies automàtiques perquè no trepitgin les bones.
3. **Guardar proves** abans de netejar: per saber com van entrar, per a l'assegurança i per a la denúncia.
4. **Triar bé la còpia.** L'última no és sempre l'última **bona**.
5. **Restaurar al costat**, no a sobre. Mirar-ho, i després posar-ho al lloc.
6. **Comprovar amb qui ho fa servir.** «El servidor va» no és el mateix que «puc fer una nòmina».
7. **Explicar-ho.** Als de dins i als de fora, encara que no se sàpiga tot. El silenci espanta més.

!!! tip "Una persona que no toqui res"
    En un incident, algú ha de **mirar el rellotge, apuntar i contestar el telèfon**. Si tothom és al teclat, ningú sap quina hora és ni què s'ha provat.

??? info "Per anar més enllà: on restaures?"
    Molts plans suposen que hi haurà una màquina. Després d'un incident, el servidor original pot ser una **prova** que no es pot tocar, o no ser de confiança. Opcions, de més ràpida a més lenta: una màquina de reserva, capacitat lliure a l'hipervisor, llogar-la al núvol (si s'ha
    assajat i la línia ho permet), o comprar-la i esperar.

    Si hi ha hagut un intrús amb permisos d'administrador, es treballa en una **xarxa aïllada** (*sala neta*): es restaura allà, es mira, s'hi posen els pegats, es canvien els secrets, i només llavors es connecta. Restaurar directament a la xarxa de producció sol acabar en una
    segona infecció.

    La diferència entre RTO i el temps total importa: entre «el servei respon» i «hem posat al dia la feina feta en paper» hi pot haver dies. Alguns plans ho mesuren com a **WRT** (*work recovery time*).

## Després

Quan tot torna a anar, hi ha una temptació enorme de no parlar-ne més. És el moment de seure una hora, **sense buscar culpables**, i respondre: què va anar bé? Què ens va sorprendre? Què canviem, qui ho fa i quan? I actualitzar els temps del pla amb els **reals**.

??? question "Preguntes de repàs"
    1. Per què el correu «còpia correcta» no demostra gaire?
    2. Quin graó de prova hauria trobat que falta la contrasenya?
    3. Posa en ordre: programa de nòmines, internet, usuaris, electricitat, base de dades.
    4. Per què s'aturen les còpies automàtiques enmig d'un incident?
    5. *(Més difícil)* La base restaurada és de les 2:00 i la carpeta de documents, de les 2:40. Quins problemes busques i com?

    ??? success "Respostes"
        1. Diu que el programa ha acabat. No diu si copiava el que toca, si hi ha dades a dins ni si es poden obrir.
        2. El segon.
        3. Electricitat, internet (o la xarxa), usuaris, base de dades, programa de nòmines.
        4. Perquè copiarien les dades ja espatllades i podrien fer fora les bones.
        5. Documents que la base no coneix (creats entre les 2:00 i les 2:40) i registres que apunten a documents que no hi són o han canviat. Es creuen les dues llistes i es revisa la diferència a mà.
