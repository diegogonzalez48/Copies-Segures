# A · Full de referència

## A srv01

| Vull… | Ordre |
| --- | --- |
| Copiar ara | `sudo systemctl start copia.service` |
| Veure les còpies | `sudo copies snapshots` |
| Què hi ha a l'última de dades | `sudo copies ls --tag dades latest` |
| En quines surt un fitxer | `sudo copies find NOM` |
| Què ha canviat entre dues | `sudo copies diff A B` |
| Restaurar a un costat | `sudo copies restore ID --target /srv/tornat --include CAMÍ` |
| Un fitxer per pantalla | `sudo copies dump ID CAMÍ` |

## A copies01

| Vull… | Ordre |
| --- | --- |
| Donar d'alta un equip | `sudo alta.sh NOM` |
| Mirar si tot va bé | `sudo -u copies copies-vigila` |
| Netejar ara | `sudo systemctl start copies-manteniment.service` |
| Copiar al disc extern | `sudo fora.sh /mnt/fora` |
| Veure qui s'hi connecta | `journalctl -u rest-server` |

## Fitxers

| Fitxer | On | Què hi ha |
| --- | --- | --- |
| `/etc/copies/que.d/*.txt` | `srv01` | Què es copia. Una llista, una còpia |
| `/etc/copies/bases.txt` | `srv01` | Quines bases de dades |
| `/etc/copies/clau` | `srv01` | La clau de l'equip |
| `/etc/copies-servidor/claus/` | `copies01` | Les claus de manteniment |
| `/etc/copies-servidor/vist.txt` | `copies01` | Avisos que ja ha mirat una persona |

## El dia dolent, en set línies

1. **Respira** i agafa el paper.
2. **Atura** les còpies automàtiques i desconnecta de la xarxa. No apaguis: la memòria també és una prova.
3. **Desa proves** i apunta l'hora de tot.
4. **Tria** l'última còpia **bona**, no l'última.
5. **Restaura a un costat**, en l'ordre del pla.
6. **Comprova** amb números i amb algú que faci servir les dades.
7. **Canvia** les contrasenyes i claus que hi havia a dins.
