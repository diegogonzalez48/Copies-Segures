#!/usr/bin/env python3
"""Un dia de feina a l'empresa: factures noves, un contracte retocat i la web."""
import random
import sys
from pathlib import Path

llavor, dia = int(sys.argv[1]), int(sys.argv[2])
r = random.Random(llavor * 100 + dia)
B = Path("/srv/empresa")
for d in ("factures", "contractes", "web"):
    (B / d).mkdir(parents=True, exist_ok=True)
if dia == 9:
    for n in range(1, 31):
        (B / f"contractes/contracte-{n:02}.txt").write_text(f"Contracte {n}\nImport anual: {r.randint(1000, 90000)} EUR\n" + "Clàusula.\n" * r.randint(20, 200), encoding="utf-8")
    for n in range(1, 41):
        (B / f"factures/0-inicial-{n:03}.csv").write_text(f"concepte;import\nservei {n};{r.randint(10, 9999)}\n", encoding="utf-8")
for n in range(1, 6):
    (B / f"factures/{9 - dia}-{n:03}.csv").write_text(f"concepte;import\nservei {n};{r.randint(10, 9999)}\n", encoding="utf-8")
c = B / f"contractes/contracte-{r.randint(1, 30):02}.txt"
c.write_text(c.read_text(encoding="utf-8") + f"Annex del dia -{dia}: {r.randint(1, 10**6)}\n", encoding="utf-8")
(B / "web/index.html").write_text(f"<h1>Empresa</h1><p>Edició {9 - dia}</p>\n", encoding="utf-8")
