# L8 · Màquines virtuals

!!! abstract "En 1 minut"
    Copiar la màquina **sencera** és la manera més ràpida de tornar a engegar. Copiar **a dins** (L4 i L6) és la manera de recuperar una taula o un fitxer amb garanties. Es fan les dues.

La instal·lació de Proxmox Backup Server, els permisos i la clau s'expliquen pas a pas a [Al Dia](https://diegogonzalez48.github.io/Al-Dia/). Aquí hi ha com encaixa al pla i com es prova.

## Quina còpia per a què

| Necessito… | Màquina sencera (PBS) | A dins (restic) |
| --- | --- | --- |
| Tornar a engegar `srv01` ara | **Sí** | Cal reinstal·lar abans |
| Una factura d'ahir | Es pot | **Sí** |
| La base de dades, coherent | Depèn de l'agent | **Sí** |
| Dades sense el sistema d'un intrús | No: torna amb tot | **Sí** |
| Un altre hipervisor o el núvol | No | **Sí** |

La quarta fila és la que decideix en un incident: una màquina sencera del dia abans pot portar l'intrús a dins.

## Que Proxmox no pugui esborrar

| Mesura | On |
| --- | --- |
| Usuari amb el rol `DatastoreBackup`, que no pot podar ni esborrar | PBS |
| La poda, com a tasca del PBS | PBS |
| El segon PBS **va a buscar** les còpies (*pull*) | El segon PBS |
| Còpies importants marcades com a **protegides** | PBS |
| PBS fora del domini, amb segon factor | PBS |
| Clau de xifratge impresa (*paper key*) | El sobre de la [L5](l05-claus.md) |

!!! note "I l'emmagatzematge S3?"
    Des de la 4.2 (abril de 2026) PBS admet oficialment desar les còpies en un S3. El bloqueig d'objectes (*Object Lock*) encara és una [petició oberta](https://bugzilla.proxmox.com/show_bug.cgi?id=6780): no comptis que un S3 faci immutables les còpies de PBS. Mira les [notes de versió](https://pbs.proxmox.com/wiki/Roadmap).

## La prova del mes

1. *pbs01 → còpia → Restore*, amb un **identificador nou** i l'opció **Unique**.
2. Abans d'engegar-la, **desconnecta'n la targeta de xarxa**. Dos `srv01` amb la mateixa adreça és un segon desastre.
3. Engega-la i cronometra fins que respon el servei, no fins que arrenca.
4. Comprova una dada d'ahir.
5. Apunta els minuts a `restaurar_min` i la data a `ultima_prova` del [pla](l01-pla.md).
6. Esborra la màquina de prova.

## Comprova què has après

??? question "La verificació de PBS surt en verd. Ja puc estar tranquil?"
    La verificació diu que els trossos són els que es van desar. No diu que la màquina arrenqui, ni que la base de dades fos coherent. Això només ho diu restaurar-la.

??? question "Per què no es restaura directament a sobre de la màquina espatllada?"
    Perquè perdries les proves i l'única alternativa si la còpia no fos bona.

## Repte

Restaura una màquina de l'aula seguint els sis passos. Compara els minuts reals amb els que havies posat al pla.
