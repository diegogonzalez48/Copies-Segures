# L3 · Un servidor que no esborra

!!! abstract "En 1 minut"
    Si `srv01` pot esborrar les seves còpies, qui entri a `srv01` també. La solució és un servidor que només accepta **afegir**. Fins i tot root de `srv01` rep un «403».

## Qui té la clau de què

```text
 srv01                                    copies01
 ┌───────────────┐   HTTPS, port 8000   ┌──────────────────────────────┐
 │ restic        ├─────────────────────►│ rest-server --append-only    │
 │ pot AFEGIR    │                      │ usuari «copies», sense shell │
 │ i LLEGIR      │                      │ neteja i vigila, a les 7     │
 └───────────────┘                      └──────────────────────────────┘
```

`copies01` **no** té cap compte del domini, **no** comparteix cap contrasenya amb ningú i només obre els ports 8000 (des dels servidors) i 22 (des de l'equip d'administració).

## Muntar copies01

```bash
sudo exemples/servidor/installa.sh
```

```bash title="exemples/servidor/installa.sh"
--8<-- "exemples/servidor/installa.sh"
```

El servei va molt tancat: usuari propi, sistema en només lectura i cap privilegi.

```ini title="exemples/servidor/rest-server.service"
--8<-- "exemples/servidor/rest-server.service"
```

Tallafocs, si `srv01` és a la .11 i administres des de la .101:

```bash
sudo ufw default deny incoming
sudo ufw allow from 10.10.10.11 to any port 8000 proto tcp
sudo ufw allow from 10.10.10.101 to any port 22 proto tcp
sudo ufw enable
```

## Donar d'alta srv01

```bash
sudo alta.sh srv01
```

Crea el repositori i **tres claus**, i les ensenya **una sola vegada**:

| Clau | On viu | Per a què |
| --- | --- | --- |
| La de l'equip | `srv01`, `/etc/copies/clau` | Fer la còpia de cada nit |
| La de manteniment | `copies01` | Comprovar i netejar |
| La de custòdia | **En un sobre tancat**, en un altre edifici | El dia que no quedi res més |

??? example "alta.sh"
    ```bash title="exemples/servidor/alta.sh"
    --8<-- "exemples/servidor/alta.sh"
    ```

## Connectar srv01

Porta-hi el fitxer `/etc/copies-servidor/tls.crt` (és públic) i:

```bash
cd Copies-Segures/exemples/client
sudo ./installa.sh /tmp/tls.crt      # demana la contrasenya de xarxa i la clau
sudo copia.sh                        # la primera còpia
sudo copies snapshots                # «copies» és restic amb la configuració d'aquest equip
```

!!! warning "Què no resol «només afegir»"
    - Qui entri a `srv01` pot **llegir** totes les còpies de `srv01`, també les antigues.
    - Pot **afegir** còpies falses, i omplir el disc. L'opció `--max-size` del servidor hi posa un límit.
    - Qui entri a **`copies01`** ho pot esborrar tot. Per això cal també el disc desconnectat.

## Errors típics

| Símptoma | Causa |
| --- | --- |
| `401 Unauthorized` acabat de donar d'alta | El servidor rellegeix els usuaris cada mig minut. `alta.sh` l'avisa, però si has editat el fitxer a mà, espera't |
| `x509: certificate is valid for …` | L'adreça no és la del certificat. Fes servir el nom, i `NOM=… IP=…` en instal·lar |
| `403 Forbidden` en fer `forget` | És el que volem |

## Comprova què has après

??? question "Per què la neteja es fa a copies01 i no a srv01?"
    Perquè netejar vol dir esborrar. Si `srv01` pogués netejar, també podria fer-ho qui hi entrés.

??? question "I si faig servir una carpeta compartida del NAS?"
    `srv01` la tindria muntada amb permís d'escriptura, i qualsevol programa que hi corri la podria destruir. Si només tens el NAS, activa-hi instantànies que l'usuari de la còpia no pugui esborrar.

## Repte

Des de `srv01`, intenta esborrar una còpia amb `sudo copies forget latest`. Què diu? Torna a mirar `sudo copies snapshots`: n'ha desaparegut cap?
