# T2 · Quant pots perdre

!!! abstract "En 1 minut"
    No hi ha còpies «bones» en general. N'hi ha que serveixen per al que **aquest negoci** pot suportar. Dues preguntes ho resumeixen: **quanta feina pots perdre** i **quant de temps pots estar aturat**.

## Un exemple de cada dia: desar la partida

En un joc, deses de tant en tant. Si et maten, tornes a l'últim punt desat. Si vas desar fa cinc minuts, tant és. Si fa tres hores, apagues la consola i te'n vas a dormir.

**Cada quant deses** decideix quant perds. I hi ha una altra cosa que no depèn d'això: **quant triga a carregar**. Són les dues mesures d'aquesta pàgina.

## Dues mesures amb nom anglès

```text
   últim punt desat         desastre                    tornes a jugar
        │◄───── RPO ─────►│◄────────── RTO ──────────►│
          feina perduda              espera
```

- **RPO** (*recovery point objective*): la feina que acceptes perdre, mesurada en temps.
- **RTO** (*recovery time objective*): el temps que acceptes estar sense servei.

La Núria copia cada nit a les 2. Si el servidor mor a les 18 h, ha perdut **setze hores** de feina de dotze persones. No és una xifra tècnica: són hores que algú haurà de tornar a fer, o no podrà.

!!! note "Objectiu no és el mateix que resultat"
    La «O» és d'*objectiu*. Dir «el nostre RTO és de 4 hores» no fa que es compleixi. Només un assaig diu quin és el temps **real**, i sol ser força més llarg.

## Qui ho decideix

No és la persona d'informàtica. Ella pot dir què costa cada opció, però el que suporta el negoci ho sap qui el porta. Preguntes que funcionen millor que «quin RPO vols?»:

- Si perdéssim la feina d'avui, la podríeu refer? Com?
- Quin és el **pitjor dia** de l'any perquè passi? *(A una gestoria: l'últim dia d'un termini d'impostos.)*
- A partir de quina hora hauríeu de trucar als clients?
- Què podríeu fer amb paper i bolígraf mentrestant?

L'última és la més útil: moltes empreses descobreixen que poden aguantar un matí, si s'ho han preparat.

## No tot val el mateix

| Sistema de la gestoria | Feina que pot perdre | Pot esperar |
| --- | --- | --- |
| Programa de nòmines i impostos | 4 hores | 1 dia |
| Carpeta de contractes | 1 dia | 2 dies |
| Correu | 1 hora | 4 hores |
| Fotos del sopar de Nadal | Un any | Per sempre |

Si es tracta tot igual, passa una de dues coses: es paga massa per les fotos o es protegeixen poc les nòmines.

## El preu de cada graó

| Vols perdre com a molt… | Què cal | Cost |
| --- | --- | --- |
| Un dia | Una còpia cada nit | Baix |
| Unes hores | Diverses còpies al dia | Baix |
| Minuts | Anar desant el diari de canvis de la base de dades | Mitjà |
| Res | Escriure sempre a dos llocs alhora | Alt, i **no treu la necessitat** de fer còpies |

??? info "Per anar més enllà: el càlcul que convenç"
    Una manera de justificar la despesa és comparar-la amb la pèrdua esperada:

    > pèrdua anual esperada = probabilitat en un any × (cost per hora aturats × hores aturats + cost de refer la feina)

    Amb xifres **inventades** per a la gestoria: 12 persones a 25 € l'hora són 300 €/h. Un incident amb 3 dies aturats (24 h) i 16 h de feina perduda costa 300 × 24 + 300 × 16 = **12.000 €**, sense comptar sancions ni clients. Si se n'espera un cada deu anys, són 1.200 € l'any. Una
    solució de 600 € l'any que el redueixi a mig dia s'explica sola.

    Dues precaucions. La probabilitat és una estimació grollera: fes el càlcul amb un valor baix i un d'alt. I la mitjana enganya amb els fets rars: ningú no paga 1.200 € cada any, es paguen 12.000 de cop, i potser l'empresa no els té.

??? info "Per anar més enllà: el temps que ningú no calcula"
    Molts RTO són impossibles per aritmètica. Llegir **2 TB** triga, com a mínim:

    | Camí | Velocitat sostinguda | Temps |
    | --- | --- | --- |
    | Xarxa d'1 Gbit/s | 110 MB/s | 5,1 h |
    | Disc extern lent | 40 MB/s | 13,9 h |
    | Internet a 100 Mbit/s | 12,5 MB/s | **44,4 h** |

    I els fitxers petits van molt més a poc a poc. Si l'RTO és de 8 hores i l'única còpia és al núvol, el pla ja ha fallat abans de començar. Solucions: una còpia **local** per anar de pressa, engegar directament des de la còpia mentre es mouen les dades, o restaurar primer
    **el que cal per treballar demà** i la resta, després.

    L'RTO inclou també adonar-se'n, decidir, trobar la clau, tenir una màquina on restaurar i comprovar. Copiar dades sol ser la part que tothom compta i no sempre la més llarga.

## Quant de temps enrere

Falta una tercera pregunta: **quants dies d'història** guardes? Un error pot trigar setmanes a veure's. Si només guardes set dies i l'error en té deu, totes les còpies ja el porten.

La solució clàssica és anar espaiant: moltes de recents i poques d'antigues.

| Es guarda | Durant | Serveix per a |
| --- | --- | --- |
| Una per dia | 2 setmanes | «Ho he esborrat ahir» |
| Una per setmana | 2 mesos | «Fa dies que no quadra» |
| Una per mes | 1 any | «Al tancament del trimestre hi era» |

I guardar-ho tot per sempre? Tampoc. Costa diners i, si hi ha dades de persones, **no s'han de conservar més del necessari** ([T6](t6-persones.md)).

??? info "Per anar més enllà: el temps que l'intrús porta a dins"
    La història ha de cobrir el temps de **detecció**, no només el de l'accident. Si un intrús passa quinze dies a dins abans d'actuar, les còpies d'aquests quinze dies tenen dades bones i un sistema compromès. D'aquí surt una idea que es fa servir al lab 4: **les dades i el sistema es
    restauren de dates diferents**.

    L'esquema de diàries, setmanals i mensuals es diu *GFS* (*grandfather-father-son*). Té una trampa: les regles «guarda'n **N**» confien en les dates que diu la còpia. Qui pugui afegir còpies falses pot fer fora les bones. Les regles «guarda tot el de les últimes N **setmanes**» ho resisteixen millor.

??? question "Preguntes de repàs"
    1. Una botiga copia cada nit a les 23 h. S'espatlla a les 20 h. Quant perd? I si copiés cada 4 hores?
    2. Per què és una mala idea que l'informàtic decideixi l'RPO tot sol?
    3. Posa un RPO i un RTO a: les fotos del teu mòbil, el teu treball de final de curs, la llista de la compra.
    4. L'informàtic diu «tenim 30 dies de còpies». Quina pregunta faries?
    5. *(Més difícil)* Una empresa té 6 TB en una còpia al núvol, una línia de 300 Mbit/s i un RTO de 24 hores. És possible?

    ??? success "Respostes"
        1. Vint-i-una hores. Cada 4 hores, com a molt 4.
        2. Perquè no sap què costa refer la feina ni quins dies són crítics. Pot equivocar-se per massa o per massa poc.
        3. Personal. El treball sol tenir un RPO d'hores i les fotos, un RTO de setmanes.
        4. Diverses: s'ha provat de restaurar la més antiga? On són? Qui les pot esborrar?
        5. No. 300 Mbit/s són uns 37,5 MB/s: 6 TB triguen unes 44 hores en el millor cas. Cal una còpia local o prioritzar.
