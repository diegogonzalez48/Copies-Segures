# L2 · restic: copiar, mirar i restaurar

!!! abstract "En 1 minut"
    **restic** és un sol programa, lliure, per a Linux, Windows i macOS. Xifra **sempre**, només desa el que ha canviat i cada còpia es veu **completa**.

## Instal·lar-lo comprovat

Al repositori d'Ubuntu hi sol haver una versió antiga. El guió baixa la publicació oficial i només l'instal·la si l'empremta coincideix:

```bash title="exemples/installa-restic.sh"
--8<-- "exemples/installa-restic.sh"
```

```bash
git clone https://github.com/diegogonzalez48/Copies-Segures
cd Copies-Segures
sudo exemples/installa-restic.sh
```

## Cinc ordres

Un assaig en una carpeta, abans de tenir servidor:

```bash
mkdir -p ~/feina && echo "versió 1" > ~/feina/notes.txt
export RESTIC_REPOSITORY=/tmp/repo RESTIC_PASSWORD=només-per-provar

restic init                                   # crea el repositori xifrat
restic backup ~/feina                         # copia
echo "versió 2" > ~/feina/notes.txt
restic backup ~/feina
restic snapshots                              # quines còpies tinc
restic diff $(restic snapshots --json | python3 -c 'import json,sys; print(*[s["short_id"] for s in json.load(sys.stdin)])')
restic restore latest --target /tmp/tornat    # restaura
```

| Paraula | Vol dir |
| --- | --- |
| **Repositori** | La carpeta on hi ha totes les còpies, xifrades |
| ***Snapshot*** | Una còpia: tot tal com era en aquell moment |
| **Deduplicació** | Si un tros ja hi és, no es torna a desar |
| **Poda** (`forget` + `prune`) | Treure còpies velles i alliberar l'espai |

No hi ha «completes» ni «incrementals» per encadenar: desar és barat com una incremental, i restaurar és senzill com una completa.

## Restaurar amb cap

!!! danger "🔒 Mai a sobre de l'original"
    Restaura en una **carpeta a part**, mira-ho i després mou-ho. Si t'has equivocat de còpia, encara tens el que hi havia. I si és un incident, l'original és una **prova**.

| Vull… | Ordre |
| --- | --- |
| Veure què hi ha a l'última | `restic ls latest` |
| Saber en quines còpies surt un fitxer | `restic find notes.txt` |
| Un sol fitxer, per pantalla | `restic dump latest /home/alumne/feina/notes.txt` |
| Una carpeta | `restic restore latest --target /tmp/tornat --include /home/alumne/feina` |
| Què canviaria, sense fer-ho | `restic restore latest --target /tmp/tornat --dry-run -vv` |
| Comprovar el que s'ha restaurat | `restic restore latest --target /tmp/tornat --verify` |

`latest` és l'última, no l'última **bona**. Al [lab 4](labs/lab4-simulacre.md) aquesta diferència ho és tot.

## Errors típics

| Símptoma | Causa |
| --- | --- |
| `wrong password or no key found` | La clau no és d'aquest repositori. **No hi ha cap recuperació possible** |
| `repository is already locked` | N'hi ha una altra en marxa, o es va tallar. Mira-ho; després, `restic unlock` |
| Acaba amb codi **3** | Ha copiat, però hi havia fitxers que no ha pogut llegir |

## Comprova què has après

??? question "Hi ha 30 còpies de 100 GB. Per què el repositori no ocupa 3 TB?"
    Perquè cada tros igual es desa una sola vegada. Ocupa els 100 GB (comprimits) més el que ha anat canviant.

??? question "Si esborro la primera còpia, es trenquen les següents?"
    No. Cada una apunta als trossos que necessita, i `prune` només treu els que ja no fa servir ningú.

## Repte

Copia una carpeta amb 200 MB, canvia una sola lletra d'un fitxer i torna a copiar. Quant diu que ha afegit (`Added to the repository`)? Per què no és ni 200 MB ni un byte?
