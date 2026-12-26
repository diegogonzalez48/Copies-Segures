# Còpies segures

Dilluns a les 8 no hi ha fitxers, ni base de dades, i una nota diu que les còpies tampoc. Què engegues primer? D'on ho treus? Quant trigaràs? CFGS ASIX, perfil professional en ciberseguretat. Curs 2026-27.

!!! abstract "En 1 minut"
    Quasi tothom fa còpies. Molta menys gent les ha **restaurat**. En aquest curs muntes un servidor de còpies que l'equip copiat **no pot esborrar**, comproves fins on pot arribar un intrús, i acabes
    recuperant una empresa sencera **amb el cronòmetre en marxa**.

## La sorpresa del curs

Hi ha una norma de neteja molt habitual: «guarda les set últimes còpies diàries». A les proves, un intrús sense permís per esborrar res va afegir vuit còpies buides amb data dels dies anteriors. Després vam simular
la neteja de cada nit:

| Norma de neteja | Còpies bones que s'esborrarien |
| --- | --- |
| Per quantitat: `--keep-daily 7` | **9 de 9** |
| Per dates: `--keep-within 14d` | **0 de 9** |

Les hauria esborrat **el servidor mateix**, fent la seva feina. Ho veuràs al [lab 2](labs/lab2-intrus.md).

## Primer, entendre-ho

Si no ets d'informàtica, o vols les idees abans que les ordres, comença per la [**Teoria**](teoria/index.md): sis pàgines que es llegeixen soles, amb exemples de cada dia i el detall tècnic en desplegables. Unes 3 hores.

## Ruta d'aprenentatge

| Bloc | Lliçó | Aprendràs a… | Temps |
| --- | --- | --- | --- |
| 1 · Pensar-ho | [L0 · Què és una còpia](l00-que-es.md) | Distingir còpia, RAID, sincronització, rèplica i instantània | 45 min |
| | [L1 · El pla](l01-pla.md) | Decidir què es recupera primer i quant es pot perdre | 90 min |
| 2 · Construir-ho | [L2 · restic](l02-restic.md) | Copiar, mirar i restaurar | 60 min |
| | [L3 · Un servidor que no esborra](l03-servidor.md) | Guardar les còpies on l'equip copiat no les pugui destruir | 90 min |
| | [L4 · Cada nit, i que avisi](l04-automatic.md) | Automatitzar, vigilar i netejar sense prendre mal | 60 min |
| | [L5 · Les claus](l05-claus.md) | No perdre-les i no regalar-les | 45 min |
| 3 · Cada cosa a la seva manera | [L6 · Bases de dades](l06-bases.md) | Fer bolcats que després es poden obrir | 75 min |
| | [L7 · El domini](l07-domini.md) | Copiar i recuperar Active Directory | 90 min |
| | [L8 · Màquines virtuals](l08-proxmox.md) | Encaixar Proxmox Backup Server i provar-lo | 60 min |
| | [L9 · El que tothom oblida](l09-oblidat.md) | Tallafocs, commutadors, núvol i normativa | 60 min |
| 4 · Laboratoris | [Lab 1 · La primera restauració](labs/lab1-restaura.md) | Tornar un fitxer, una carpeta i una taula | 60 min |
| | [Lab 2 · L'intrús](labs/lab2-intrus.md) | Atacar les teves pròpies còpies | 90 min |
| | [Lab 3 · Les còpies heretades](labs/lab3-heretat.md) | Trobar deu errors en un sistema que «funciona» | 90 min |
| | [Lab 4 · Dilluns a les 8](labs/lab4-simulacre.md) | Recuperar l'empresa contra rellotge, amb informe | 3 h |

Unes **18 hores**, a banda de la teoria. Curs curt, de 6 hores: L0, L1, L2, L3 i lab 1.

## Què necessites

| Màquina | Sistema | Memòria | Adreça | Fa de |
| --- | --- | --- | --- | --- |
| `srv01` | Ubuntu Server 26.04 | 2 GB | 10.10.10.11 | El servidor de l'empresa |
| `copies01` | Ubuntu Server 26.04 | 1 GB | 10.10.10.60 | On es guarden les còpies |

**Amb una sola màquina també es pot fer tot el curs**: és com s'executen les proves automàtiques. Instal·la-hi el servidor i el client, i apunta `127.0.0.1 copies01.empresa.lab` a `/etc/hosts`. Serveix per aprendre; a
l'empresa, mai.

La L7 fa servir el `dc01` de 0374 i la L8, el Proxmox de l'aula.

!!! danger "Màquines d'un sol ús"
    Els labs 2 i 4 **espatllen dades a propòsit**. Els guions només s'executen si existeix el fitxer `/etc/copies/laboratori`. No el creïs mai en un equip de veritat.

## Versió de referència (desembre de 2026)

| Component | Versió | Suport |
| --- | --- | --- |
| **restic** | 0.20.0 (19/11/2026) | Només l'última. Corregeix dues fallades de seguretat en restaurar: no en facis servir cap d'anterior |
| **rest-server** | 0.15.0 | Només l'última |
| Proxmox Backup Server | 4.2 | Mentre en tingui Debian 13 |
| PostgreSQL | 18, el d'Ubuntu 26.04 | Fins al 14/11/2030 |

!!! note "Llicència i autoria"
    Material docent de Diego González (curs 2026-27), amb llicència [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/deed.ca). Les marques són dels seus propietaris; aquest curs no hi té cap relació.
