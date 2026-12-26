# C · Plantilles

Per copiar i imprimir. El pla ha de cabre en **un full**.

## Pla de recuperació

```text
EMPRESA ______________________   VERSIÓ ____  DATA __________

QUI DECIDEIX    ______________________  tel. ______________
QUI RESTAURA    ______________________  tel. ______________
QUI AVISA       ______________________  tel. ______________
PROVEÏDORS      ______________________  tel. ______________

ON SÓN LES CÒPIES
  1. ____________________   2. ____________________   3. ____________________
ON ÉS EL SOBRE DE LA CLAU ____________________  QUI EL POT OBRIR ____________

ORDRE  SISTEMA        DEPÈN DE       MINUTS   RPO    RTO    ÚLTIMA PROVA
 1     ____________   ____________   ______   _____  _____  ____________
 2     ____________   ____________   ______   _____  _____  ____________
 3     ____________   ____________   ______   _____  _____  ____________
 4     ____________   ____________   ______   _____  _____  ____________

COM SÉ QUE CADA COSA FUNCIONA (una prova amb un número)
 1. ______________________________________________________
 2. ______________________________________________________
```

## Full de registre

```text
HORA    QUI    QUÈ S'HA FET                                  RESULTAT
_____   ____   ___________________________________________   ____________
_____   ____   ___________________________________________   ____________
```

## Prova de restauració (cada trimestre)

| Camp | Valor |
| --- | --- |
| Data i qui la fa | |
| Què s'ha restaurat | |
| De quina còpia (data i identificador) | |
| Minuts, de principi a servei en marxa | |
| Com s'ha comprovat | |
| Què ha fallat | |
| Què canvia al pla | |

## Informe del simulacre

```text
1. RESUM PER A LA DIRECCIÓ (10 línies: què ha passat, què s'ha perdut, què es demana)
2. CRONOLOGIA
3. RESULTAT        RPO del pla ____  real ____      RTO del pla ____  real ____
4. QUÈ HA ANAT BÉ
5. MILLORES        què / qui / quan   (tres)
6. NOTIFICACIONS   dades personals: sí/no   autoritat: ____   abans de: ____
```
