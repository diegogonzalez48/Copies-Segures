# L7 · El domini

!!! abstract "En 1 minut"
    Si cau **un** controlador i en tens un altre, no restauris res: fes-ne un de nou. Si han caigut **tots**, tota l'empresa espera que recuperis la còpia de l'**estat del sistema**. Aquesta còpia porta els hashs de totes les contrasenyes.

## Què ha passat, i què fas

| Situació | Què es fa |
| --- | --- |
| S'ha esborrat un usuari | **Paperera de reciclatge** d'AD. Activa-la abans |
| Ha mort un controlador de dos | Se'n munta un de nou i es replica |
| Han mort tots, o hi ha hagut un intrús amb poder al domini | **Recuperació del bosc**, des de còpia |

```powershell
# Una sola vegada, i no es pot desactivar
Enable-ADOptionalFeature 'Recycle Bin Feature' -Scope ForestOrConfigurationSet -Target empresa.lab

# Tornar la Marta amb els seus grups
Get-ADObject -Filter 'samAccountName -eq "marta"' -IncludeDeletedObjects | Restore-ADObject
```

## Copiar l'estat del sistema

En un disc que **no** sigui el del sistema:

```powershell title="exemples/windows/copia-estat.ps1"
--8<-- "exemples/windows/copia-estat.ps1"
```

!!! danger "🔒 Qui té aquesta còpia té el domini"
    A dins hi ha la base de dades sencera, amb els hashs de tothom i el de `krbtgt`. Es guarda xifrada, amb menys gent que hi pugui accedir que a cap altra, i mai en una carpeta del mateix domini.

Quatre detalls que se solen descobrir massa tard:

- La contrasenya de **DSRM**, el mode de restauració, no és la de l'administrador. Prova-la un cop l'any.
- L'estat del sistema es restaura **al mateix servidor**. Per a un maquinari diferent, cal la còpia del **servidor sencer**.
- Una còpia més antiga que la vida dels objectes esborrats (180 dies als boscos actuals) no s'ha de fer servir.
- Cal copiar-ne almenys **un per domini**, i millor dos.

## Recuperar el bosc

És un procediment llarg i Microsoft en té una [guia oficial](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/forest-recovery-guide/ad-forest-recovery-guide). La idea:

1. Tots els controladors, **apagats**. Es treballa en una xarxa aïllada.
2. Es restaura **un** controlador per domini, d'una còpia **anterior a l'intrús**.
3. SYSVOL d'aquest controlador passa a ser el que mana.
4. Assumeix les funcions FSMO i se n'esborren els altres controladors.
5. S'augmenta el nombre de RID disponibles i s'invalida el conjunt actual, perquè no es repeteixi cap SID.
6. Es canvia la contrasenya de **`krbtgt` dues vegades**, amb **10 hores** entremig (o més, si els tiquets duren més).
7. Els altres controladors es fan **de nou**, no es restauren.

??? info "Per què dues vegades?"
    El compte `krbtgt` recorda les **dues** últimes contrasenyes i accepta tiquets de totes dues. Amb un sol canvi, qui tingui l'antiga encara pot fabricar tiquets. Les 10 hores són la durada per defecte d'un tiquet.

!!! warning "Una instantània no és una còpia del domini"
    Tornar enrere un controlador amb una instantània, mentre n'hi ha d'altres, pot donar rèpliques incoherents. Windows ho detecta si l'hipervisor hi col·labora, però no en facis el teu pla.

## Assajar-ho sense Windows

Samba fa el mateix paper i es pot copiar i obrir en segons. Aquest guió copia el domini amb el servei en marxa:

```bash title="exemples/domini/copia-samba.sh"
--8<-- "exemples/domini/copia-samba.sh"
```

I aquest l'obre en una carpeta a part i diu qui hi ha:

```bash title="exemples/domini/prova-samba.sh"
--8<-- "exemples/domini/prova-samba.sh"
```

```text
Usuaris: Administrator Guest krbtgt marta
```

En restaurar, Samba demana un nom de controlador **nou** i esborra els antics. És el mateix que fa la guia de Microsoft, en una sola ordre.

## Comprova què has après

??? question "L'intrús va entrar fa deu dies i tens una còpia d'ahir. Per què no la restaures?"
    Perquè portaria també els comptes i els permisos que s'hagi creat. Cal una còpia d'abans, i acceptar que es perden deu dies de canvis: es tornen a fer a mà, mirant-los.

??? question "Tens dos controladors i se n'ha cremat un. Per què és millor no restaurar-lo?"
    Perquè l'altre té les dades d'avui i la còpia, les d'ahir. Un de nou es replica i queda al dia, sense riscos.

## Repte

Al `dc01` de 0374, amb una instantània feta: esborra un usuari que sigui a dos grups i recupera'l amb la paperera. Conserva els grups? Quant has trigat?
