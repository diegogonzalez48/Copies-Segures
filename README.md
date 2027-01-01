# Còpies segures

**🌐 Web: <https://diegogonzalez48.github.io/Copies-Segures/>**

Fer còpies que un intrús no pugui esborrar, i **recuperar una empresa sencera** contra rellotge: restic, rest-server, PostgreSQL, Active Directory i Proxmox Backup Server. CFGS ASIX, perfil professional en
ciberseguretat (material de suport per a 0369, 0372, 0374, 0377, 0378, C037, C038 i 0379).

| Part | Contingut |
| --- | --- |
| [Teoria T1–T6](docs/teoria/index.md) | Què és, per a què serveix i què aporta, sense muntar res i per a dos nivells |
| [L0–L1](docs/l00-que-es.md) | Què és una còpia i el pla: RPO, RTO i ordre |
| [L2–L5](docs/l02-restic.md) | restic, servidor que només deixa afegir, vigilància i claus |
| [L6–L9](docs/l06-bases.md) | Bases de dades, domini, màquines virtuals, núvol i normativa |
| [Labs 1–4](docs/labs/lab1-restaura.md) | Restaurar, atacar les còpies, revisar-ne unes d'heretades i el simulacre |

## Els guions

| Carpeta | Què fa |
| --- | --- |
| `exemples/servidor` | `copies01`: instal·lació, altes, vigilància, neteja i disc extern |
| `exemples/client` | `srv01`: còpia de cada nit |
| `exemples/pla` | Posa en ordre un pla i en treu els avisos |
| `exemples/domini`, `exemples/windows` | Còpia del domini, amb Samba i amb Windows Server |
| `exemples/lab2-intrus`, `exemples/lab4-simulacre` | Els laboratoris. **Espatllen dades a propòsit** i només s'executen si existeix `/etc/copies/laboratori` |

`exemples/lab3-heretat` està **mal fet a propòsit**: no el facis servir de model.

## Proves

```bash
sudo proves/prova.sh --sí      # Ubuntu 26.04 d'un sol ús
```

**Provat el 26/12/2026** a GitHub amb Ubuntu 26.04 i, en local, amb Ubuntu 24.04: instal·lació, còpia i manteniment amb systemd, set intents d'esborrar o falsejar les còpies, neteja per quantitat i per dates, simulacre complet amb
recuperació de fitxers i de PostgreSQL, i còpia d'un domini Samba oberta en un altre lloc.

**No provat:** Windows Server (el guió només s'ha analitzat) i la recuperació del bosc, Proxmox Backup Server, un disc extern de veritat (s'ha fet amb un disc en memòria), dues màquines separades amb tallafocs, MariaDB, i el
simulacre amb alumnat.

## Web i manteniment

Es genera amb [Zensical](https://zensical.org/) i es publica a GitHub Pages amb cada `push` a `main` (Settings → Pages → Source: GitHub Actions).

| Component | Versió | On es canvia |
| --- | --- | --- |
| restic | 0.20.0 | `exemples/installa-restic.sh`: versió i empremta, **a mà** |
| rest-server | 0.15.0 | `exemples/servidor/installa.sh`: versió i empremta, **a mà** |
| Zensical | 0.1.8 (beta, MIT) | Dependabot |

- `exemples.yml`: tota la prova, quan canvien els guions i l'1 de cada mes. `auditoria.yml`: `pip-audit`, ShellCheck, PSScriptAnalyzer i enllaços. Dependabot, cada dilluns.

Els dibuixos són a `docs/assets/images/` i es generen amb `python3 eines/dibuixos/genera.py` (només biblioteca estàndard). No es retoquen a mà.

Contingut: [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/deed.ca).
