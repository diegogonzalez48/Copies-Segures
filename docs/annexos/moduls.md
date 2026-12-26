# D · Ús als mòduls

| Mòdul | Què se'n fa servir |
| --- | --- |
| **0369** Implantació de sistemes operatius (1r) | Teoria T1. L0 i L2, després de la seva A3; lab 1, casos A i B |
| **0378** Seguretat i alta disponibilitat (1r) | Teoria T1 a T4. L0, L1, L2 i L5, a l'A2. És el criteri 1j\*: còpies 3-2-1 amb restauració comprovada |
| **0372** Gestió de bases de dades (1r) | L6 i lab 1, cas C, amb l'A9 |
| **0377** Administració de SGBD (1r) | L6, i comparar amb l'arxivament del WAL |
| **0374** Administració de sistemes operatius | L4 amb l'A7 (temporitzadors), L7 amb l'A3 (domini) |
| **C037** Seguretat en sistemes, xarxes i serveis | L3, L5 i lab 2, com a bastionatge verificat |
| **C038** Ciberseguretat i *hacking* ètic | Teoria T4 i T5. Labs 2 i 3. El **lab 4** encaixa amb l'A8 (contingència i informe) |
| **0379** Projecte intermodular | Teoria T2 i T6. L1, L9 i les plantilles, com a part del lliurament |

Les adreces no trepitgen les d'altres mòduls: `srv01` és el de 0369 (.11) i `copies01` és a la .60 (la .50 és el `mon01` de Monitoratge segur).

## Amb els altres cursos

| Curs | Com s'hi connecta |
| --- | --- |
| [SQL segur](https://diegogonzalez48.github.io/SQL-Segur/) | Recuperar una base a un segon concret |
| [Al Dia](https://diegogonzalez48.github.io/Al-Dia/) | Instal·lar i mantenir Proxmox Backup Server |
| [OPNsense segur](https://diegogonzalez48.github.io/OPNsense-Segur/) | La còpia del tallafocs |
| [Identitat segura](https://diegogonzalez48.github.io/Identitat-Segura/) | La còpia de Keycloak |
| [Ansible segur](https://diegogonzalez48.github.io/Ansible-Segur/) | Instal·lar el client a vint servidors |

## Repartiment

| Sessió | Contingut |
| --- | --- |
| 1 | L0 i comença la L1 |
| 2 | L1 i L2 |
| 3 i 4 | L3 i lab 1 |
| 5 | L4 i L5 |
| 6 | L6 |
| 7 | Lab 2 |
| 8 | L7 |
| 9 | L8 i L9 |
| 10 | Lab 3 |
| 11 i 12 | Lab 4 |

Sessions d'una hora i mitja aproximadament.

## Per al docent

- **Executa el lab 4 tu primer.** Compta que el guió crea serveis i dades: màquina virtual amb instantània.
- Les solucions són públiques. Per avaluar, canvia el número de grup de `prepara.sh`, demana la **justificació** i mira el full de registre.
- `/var/lib/simulacre` té els resums correctes. Un alumne amb `sudo` els pot llegir, però no li serveixen per recuperar res.
