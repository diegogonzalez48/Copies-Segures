#!/usr/bin/env python3
"""Posa en ordre un pla de recuperació i diu què no quadra.

Ús: python3 pla.py pla.csv [--avui 2026-12-26]
Suposa que hi ha una sola persona restaurant, un sistema darrere l'altre.
"""
import argparse
import csv
import sys
from datetime import date
from graphlib import CycleError, TopologicalSorter

p = argparse.ArgumentParser()
p.add_argument("fitxer")
p.add_argument("--avui", type=date.fromisoformat, default=date.today())
a = p.parse_args()

with open(a.fitxer, encoding="utf-8", newline="") as f:
    files = {r["sistema"]: r for r in csv.DictReader(f)}
for r in files.values():
    r["depen"] = [d for d in r["depen"].split(";") if d]
avisos = [f"{s}: depèn de «{d}», que no és al pla" for s, r in files.items() for d in r["depen"] if d not in files]

# Entre els que ja es poden restaurar, primer el que té menys marge.
ordena = TopologicalSorter({s: [d for d in r["depen"] if d in files] for s, r in files.items()})
try:
    ordena.prepare()
except CycleError as e:
    sys.exit("Dependència circular: " + " -> ".join(reversed(e.args[1])))
llestos, minut = [], 0
print(f"{'':3}{'sistema':12}{'comença':>9}{'a punt':>9}{'RTO':>8}")
n = 0
while ordena.is_active():
    llestos += ordena.get_ready()
    llestos.sort(key=lambda s: float(files[s]["rto_h"]))
    s = llestos.pop(0)
    r, n = files[s], n + 1
    inici, minut = minut, minut + int(r["restaurar_min"])
    tard = minut > float(r["rto_h"]) * 60
    print(f"{n:2} {s:12}{inici // 60:>6}h{inici % 60:02}{minut // 60:>6}h{minut % 60:02}{r['rto_h']:>7}h{'  TARD' if tard else ''}")
    if tard:
        avisos.append(f"{s}: estarà a punt en {minut // 60}h{minut % 60:02} i el màxim són {r['rto_h']} h")
    if float(r["cada_h"]) > float(r["rpo_h"]):
        avisos.append(f"{s}: es copia cada {r['cada_h']} h i només es poden perdre {r['rpo_h']} h")
    if int(r["copies"]) < 3:
        avisos.append(f"{s}: {r['copies']} còpies, i en calen 3")
    if r["fora_linia"] != "si":
        avisos.append(f"{s}: cap còpia fora de línia o immutable")
    if not r["ultima_prova"]:
        avisos.append(f"{s}: no s'ha restaurat mai")
    elif (dies := (a.avui - date.fromisoformat(r["ultima_prova"])).days) > 92:
        avisos.append(f"{s}: l'última prova de restauració és de fa {dies} dies")
    ordena.done(s)
print()
for x in avisos:
    print("AVÍS ", x)
print(f"{len(avisos)} avisos")
sys.exit(1 if avisos else 0)
