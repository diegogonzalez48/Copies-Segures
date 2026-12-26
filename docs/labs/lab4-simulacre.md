# Lab 4 · Dilluns a les 8

| Camp | Valor |
| --- | --- |
| **Objectiu** | Recuperar l'empresa contra rellotge, sense tornar a deixar entrar l'intrús, i explicar-ho en un informe |
| **Lliçons** | Totes |
| **Durada** | 3 hores: 30 min de preparació, 90 de simulacre i 60 d'informe |

## Els papers

| Paper | Què fa |
| --- | --- |
| **Coordinació** | Decideix i mira el rellotge. **No toca el teclat** |
| **Tècnica** | Executa. Diu en veu alta cada ordre abans de prémer Intro |
| **Registre** | Apunta hora, acció i resultat. És la meitat de l'informe |

Amb dues persones, coordinació i registre van juntes.

## Preparació

Amb un **repositori nou** ([annex B](../annexos/problemes.md)), a `srv01`:

```bash
sudo exemples/lab4-simulacre/prepara.sh NÚMERO_DE_GRUP
```

Teniu 20 minuts per escriure el vostre pla en **un full de paper**, amb la [plantilla](../annexos/plantilles.md). Després, els portàtils es tanquen i només val el paper.

## El desastre

Ho executa el docent, o un altre grup:

```bash
sudo exemples/lab4-simulacre/desastre.sh
```

!!! info "Què fa i què no"
    No és cap programa maliciós: no xifra, no es propaga i només toca les dades inventades. Canvia el contingut dels fitxers per bytes a l'atzar, esborra la base de dades, deixa una nota i engega el cronòmetre.

## El que sabeu

- Els fitxers acaben en `.perdut` i la base de dades no hi és.
- Una veïna diu que «fa dies que el servidor feia coses rares».
- La nota diu que les còpies tampoc no hi són. Serà veritat?

## Les decisions

No hi ha instruccions pas a pas, però sí un ordre que no s'ha de saltar:

1. **Contenir.** Què atures perquè no empitjori?
2. **Desar proves.** Què et fa falta conservar abans de tocar res?
3. **Triar la còpia.** És bona l'última? I per a les dades, i per al sistema, és la mateixa resposta?
4. **Treure l'intrús.** Quin dia va aparèixer una cosa que ningú no reconeix?
5. **Restaurar** a un costat, mirar i posar al lloc.
6. **Comprovar** amb números.

??? tip "Pista 1 (5 minuts de penalització)"
    `sudo copies snapshots --tag dades` i, a `copies01`, `sudo -u copies copies-vigila`.

??? tip "Pista 2 (10 minuts de penalització)"
    Compara dues còpies consecutives de `sistema` amb `sudo copies diff PRIMERA SEGONA`. Fes-ho amb cada parella.

## La comprovació

```bash
sudo python3 exemples/lab4-simulacre/comprova.py
```

```text
BÉ   Els fitxers són els de l'última còpia bona     116 de 116
BÉ   No queden fitxers espatllats                   0 de més
BÉ   La base de dades hi és, sencera                225 comandes de 40 clients
BÉ   La tasca de l'intrús ja no hi és
BÉ   S'han desat proves abans de restaurar          /var/evidencies
BÉ   Dins del termini (90 min)                      64 min
```

El temps de la mostra és un exemple. Les proves es desen a `/var/evidencies`: la nota, els fitxers espatllats i la tasca de l'intrús.

??? success "Solució (no l'obris abans del simulacre)"
    L'última còpia de `dades` es va fer **després** del desastre: és plena de fitxers `.perdut`. Cal la d'abans.

    Al `diff` de les còpies de `sistema` surt el dia que va entrar l'intrús:

    ```text
    +    /etc/cron.d/actualitza-cache
    +    /usr/local/bin/actualitza-cache
    ```

    Les **dades** es tornen de l'última còpia bona, encara que l'intrús ja hi fos: són factures, i s'han de revisar. El **sistema** no es restaura sencer: se'n treu el que ha afegit, o es torna a instal·lar.

    ```bash title="proves/solucio-lab4.sh"
    --8<-- "proves/solucio-lab4.sh"
    ```

    En una empresa de veritat, amb un administrador compromès, **es reinstal·la** el servidor. Treure la tasca que has trobat no diu res de les que no has trobat.

## L'informe

Màxim **dues pàgines**, amb la [plantilla](../annexos/plantilles.md):

- **Per a la direcció** (mitja pàgina): què ha passat, què s'ha perdut, què es demana.
- **Cronologia**, del full de registre.
- **RPO i RTO reals**, al costat dels del pla.
- **Tres millores**, amb responsable i data.
- **Avisos**: hi havia dades personals? A qui s'ha de notificar, i abans de quina hora?

## Com s'avalua (proposta)

| Criteri | Pes |
| --- | --- |
| Resultat de `comprova.py` | 30 % |
| Ordre: contenir, desar proves, triar, restaurar | 25 % |
| Tria de la còpia, **justificada** | 20 % |
| Informe i registre | 25 % |

El temps compta, però menys que l'ordre. Qui restaura en deu minuts i torna a deixar entrar l'intrús no ha recuperat res.
