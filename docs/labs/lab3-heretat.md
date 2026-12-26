# Lab 3 · Les còpies heretades

| Camp | Valor |
| --- | --- |
| **Objectiu** | Trobar deu errors en un sistema de còpies que porta set anys «funcionant», i proposar en quin ordre s'arreglen |
| **Lliçons** | L1, L4, L5 i L6 |
| **Durada** | 1 h 30 min |

## La situació

En Pere va plegar fa un any. El gerent et diu: «De les còpies no te n'has de preocupar, cada dia surt un OK». Tens quatre fitxers, a `exemples/lab3-heretat/`:

```bash title="copia-vella.sh"
--8<-- "exemples/lab3-heretat/copia-vella.sh"
```

```text title="crontab.txt"
--8<-- "exemples/lab3-heretat/crontab.txt"
```

```text title="copia.log"
--8<-- "exemples/lab3-heretat/copia.log"
```

```text title="pla.csv"
--8<-- "exemples/lab3-heretat/pla.csv"
```

## La feina

1. Llegeix-ho **sense executar res** i apunta tot el que et sembli malament.
2. Contesta: si la base de dades es perd **avui, 10 de desembre**, de quin dia són les dades que recuperes?
3. Passa el pla pel programa de la [L1](../l01-pla.md). Què diu d'entrada? Arregla-ho i torna-hi.
4. Omple l'informe: què falla, què pot passar, com s'arregla i què va primer.

| # | Què falla | Què pot passar | Com s'arregla | Ordre |
| --- | --- | --- | --- | --- |
| 1 | | | | |

??? tip "Pistes, si t'encalles"
    - Mira els números del registre, no la paraula «OK».
    - Quants dies de còpies bones queden, i quants en quedaran dilluns?
    - Què hi ha dins de la carpeta de les còpies, a més de les còpies?
    - Falta alguna línia, al registre?

??? success "Solució"
    | # | Què falla | Què pot passar |
    | --- | --- | --- |
    | 1 | Sense `pipefail`: escriu «OK» passi el que passi | Des de l'1 de desembre, cada bolcat fa **20 bytes**: és buit |
    | 2 | `2>/dev/null` pertot, també al `crontab` | L'error que ho explicaria s'ha llençat cada nit |
    | 3 | Guarda els 7 últims **per quantitat** | Els buits han fet fora els bons. El 7 de desembre es va esborrar l'últim |
    | 4 | `rsync --delete` | No hi ha història dels fitxers: només ahir, amb els errors d'ahir |
    | 5 | El NAS sempre muntat amb escriptura | Qui entri a `srv01` destrueix les còpies |
    | 6 | La contrasenya de l'administrador del **domini** a `fstab` i al guió, la mateixa per a tot | Qui llegeixi un fitxer té l'empresa |
    | 7 | `claus-xifratge.txt` es copia al costat de les còpies | El xifratge no serveix de res |
    | 8 | No comprova si el NAS està muntat | Sense NAS, copia al disc de `srv01`, i diu «OK» |
    | 9 | Res fora de l'edifici ni desconnectat | Un incendi o un intrús s'ho emporta tot |
    | 10 | L'última prova és del març de 2024, i la resta no s'ha provat mai | Ningú no sap quant es triga, ni si es pot |

    **Pregunta 2:** de cap. Els set bolcats que queden són buits. El dia 29 de novembre, a més, no es va executar i ningú no ho va veure.

    **Pregunta 3:** `Dependència circular: domini -> nas01 -> domini`. La còpia del domini és al NAS, i per entrar al NAS cal el domini. Traient la dependència (un compte propi al NAS), surten 17 avisos.

    **Ordre raonable:** primer, avui mateix, un bolcat a mà, comprovat i desat fora. Després 1, 2 i 3, perquè ara mateix no hi ha còpia. Després 5, 6 i 7. Després, la resta amb el muntatge del curs.

## Explica-ho al gerent

Escriu **cinc línies** per al gerent. Sense tecnicismes, sense culpar en Pere i amb una petició concreta. És la part que costa més.
