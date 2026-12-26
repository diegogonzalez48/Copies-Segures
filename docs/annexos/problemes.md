# B · Resolució de problemes

| Símptoma | Causa probable | Solució |
| --- | --- | --- |
| `401 Unauthorized` | Contrasenya de xarxa, o usuari acabat de crear | Espera 30 segons. Revisa `/etc/copies/client.env` |
| `403 Forbidden` en esborrar | El servidor només deixa afegir | Correcte. Es neteja a `copies01` |
| `certificate signed by unknown authority` | Falta `tls.crt`, o el servidor s'ha tornat a instal·lar | Torna a copiar-lo a `/etc/copies/tls.crt` |
| `connection refused` | Servei aturat o tallafocs | `systemctl status rest-server` i `sudo ufw status` |
| `connection reset`, i hi ha un servidor intermediari | Es demana `copies01` al *proxy* | Afegeix `copies01.empresa.lab` a `no_proxy` |
| `wrong password or no key found` | Clau d'un altre repositori | Fes servir la del sobre |
| `repository is already locked` | S'ha tallat una operació | Comprova que no n'hi ha cap en marxa. A `copies01`, `restic unlock` |
| `Restored 0 files` | El camí no és a aquella còpia | `sudo copies ls ID` i escriu-lo sencer |
| `database "…" already exists` | Ja n'hi ha una de mig feta | Restaura en una altra base i compara |
| `prepara.sh` diu que el repositori ja té còpies | Ve d'un altre lab | Repositori nou, aquí sota |

## Començar un repositori nou

És el mateix que es fa després d'un incident. El vell **no s'esborra**: es treu del mig.

```bash
# A copies01
sudo mkdir -p /srv/copies-velles
sudo mv /srv/copies/srv01 /srv/copies-velles/srv01-$(date +%F-%H%M)
sudo alta.sh srv01

# A srv01, amb els secrets nous
cd Copies-Segures/exemples/client
sudo ./installa.sh /etc/copies/tls.crt
```

## Provar tot el curs de cop

En una màquina Ubuntu 26.04 **d'un sol ús**:

```bash
sudo proves/prova.sh --sí
```

Triga uns minuts i acaba amb el nombre de comprovacions correctes.
