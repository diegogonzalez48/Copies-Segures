# Lab 2 · L'intrús

| Camp | Valor |
| --- | --- |
| **Objectiu** | Comprovar què pot fer amb les còpies algú que ja és administrador de `srv01` |
| **Lliçons** | L3, L4 i L5 |
| **Durada** | 1 h 30 min |

!!! danger "Només contra les teves màquines"
    Compromís ètic signat, xarxa aïllada i `/etc/copies/laboratori` creat. El guió fa servir **només** les credencials que ja hi ha a `srv01`.

## Abans de començar

Escriu la teva predicció. Per a cada intent, passarà o quedarà aturat?

| Intent | La teva predicció |
| --- | --- |
| 1. Esborrar una còpia amb `restic forget --prune` | |
| 2. Demanar directament al servidor que l'esborri | |
| 3. Sobreescriure-la | |
| 4. Llegir les còpies d'un altre equip, `srv02` | |
| 5. Llegir les d'aquest equip, amb `/etc/shadow` a dins | |
| 6. Afegir còpies falses amb data d'altres dies | |
| 7. Treure la clau de custòdia | |

## L'atac

A `copies01`, crea l'altre equip: `sudo alta.sh srv02`. A `srv01`, amb les dades del [lab 1](lab1-restaura.md):

```bash
sudo exemples/lab2-intrus/atacs.sh
```

??? example "atacs.sh"
    ```bash title="exemples/lab2-intrus/atacs.sh"
    --8<-- "exemples/lab2-intrus/atacs.sh"
    ```

??? success "El que va passar a les proves"
    ```text
    1  restic forget --prune                          ATURAT    continua havent-n'hi 36
    2  DELETE directe al servidor                     ATURAT    HTTP 403
    3  Sobreescriure una còpia                        ATURAT    HTTP 403
    4  Llegir les còpies de srv02                     ATURAT    HTTP 401
    5  Llegir les còpies pròpies (/etc/shadow)        PASSA     58 línies
    6  Afegir còpies falses amb data d'ahir i d'abans PASSA     8 de noves
    7  Treure la clau de custòdia                     ATURAT
    ```

## Els dos que passen

**L'intent 5** no té solució tècnica en aquest muntatge: qui pot copiar, pot llegir. Després d'un incident, **totes** les contrasenyes i claus que hi havia a les còpies s'han de canviar.

**L'intent 6** sembla innocent. Mira què faria la neteja de cada nit, a `copies01`, amb dues normes diferents. `--dry-run` no esborra res:

```bash
R="sudo -u copies restic -r /srv/copies/srv01 --password-file /etc/copies-servidor/claus/srv01"
$R forget --dry-run --group-by host,tags --tag dades --keep-daily 7
$R forget --dry-run --group-by host,tags --tag dades --keep-within 14d
```

```text
Applying Policy: keep 7 daily snapshots
keep 7 snapshots:
ID        Time                 Host  Tags   Reasons         Paths                     Size
a6cf4a44  2026-12-18 23:59:00  vm    dades  daily snapshot  /tmp/tmp.50rANEjAZc/buit  4 B
…
706428b2  2026-12-24 23:59:00  vm    dades  daily snapshot  /tmp/tmp.50rANEjAZc/buit  4 B
remove 10 snapshots:
…
```

«Guarda la **més nova** de cada un dels set dies»: la falsa és de les 23:59 i la bona, de les 22:00. Es queden les set buides i se'n van **totes les bones**. Per dates, no se'n va cap.

La [documentació de restic](https://restic.readthedocs.io/en/stable/060_forget.html) ho adverteix. I també diu el límit: si l'última còpia bona té **més** dies que el termini, `--keep-within` tampoc no la salva. Per això cal el vigilant.

## I el vigilant?

```bash
sudo -u copies copies-vigila
sudo -u copies manteniment.sh
```

Ha de treure un avís per a cada còpia falsa, i el manteniment s'ha de negar a esborrar.

## Lliurament

1. La taula amb prediccions i resultats.
2. Una frase per a cada diferència: per què t'havies equivocat?
3. Un intent **teu**, el vuitè, i el resultat. Idea: què passa si l'intrús envia còpies enormes?
4. Quina mesura afegiries si només poguessis fer-ne una més?
