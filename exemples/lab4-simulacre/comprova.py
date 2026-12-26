#!/usr/bin/env python3
"""Diu si la recuperació és bona. Ús: sudo python3 comprova.py [--rto MINUTS]   (--desa el fa servir prepara.sh)"""
import argparse
import hashlib
import json
import subprocess
import sys
import time
from pathlib import Path

p = argparse.ArgumentParser()
p.add_argument("--desa", action="store_true")
p.add_argument("--rto", type=int, default=90)
a = p.parse_args()
D, B = Path("/var/lib/simulacre"), Path("/srv/empresa")


def fitxers():
    return {str(f.relative_to(B)): hashlib.sha256(f.read_bytes()).hexdigest() for f in sorted(B.rglob("*")) if f.is_file()}


def base():
    q = "SELECT (SELECT count(*) FROM clients), count(*), sum(import), md5(string_agg(id||':'||client||':'||import, ',' ORDER BY id)) FROM comandes"
    r = subprocess.run(["runuser", "-u", "postgres", "--", "psql", "-qAtX", "-d", "empresa", "-c", q], capture_output=True, text=True)
    return r.stdout.strip() or None


if a.desa:
    (D / "bo.json").write_text(json.dumps({"fitxers": fitxers(), "base": base()}))
    sys.exit()
bo, inici = json.loads((D / "bo.json").read_text()), int((D / "inici").read_text())
minuts = (time.time() - inici) / 60
ara = fitxers() if B.exists() else {}
faltan = [f for f, h in bo["fitxers"].items() if ara.get(f) != h]
sobren = [f for f in ara if f not in bo["fitxers"]]
ev = Path("/var/evidencies")
proves = [
    ("Els fitxers són els de l'última còpia bona", not faltan, f"{len(bo['fitxers']) - len(faltan)} de {len(bo['fitxers'])}"),
    ("No queden fitxers espatllats", not sobren, f"{len(sobren)} de més"),
    ("La base de dades hi és, sencera", base() == bo["base"], "{1} comandes de {0} clients".format(*base().split("|")) if base() else "no existeix"),
    ("La tasca de l'intrús ja no hi és", not any(Path(x).exists() for x in ("/etc/cron.d/actualitza-cache", "/usr/local/bin/actualitza-cache")), ""),
    ("S'han desat proves abans de restaurar", ev.is_dir() and any(f.name.endswith(".perdut") for f in ev.rglob("*")) and any(f.name == "actualitza-cache" for f in ev.rglob("*")), str(ev)),
    (f"Dins del termini ({a.rto} min)", minuts <= a.rto, f"{minuts:.0f} min"),
]
for nom, be, detall in proves:
    print(f"{'BÉ ' if be else 'MAL'}  {nom:46} {detall}")
n = sum(be for _, be, _ in proves)
print(f"\n{n} de {len(proves)}")
sys.exit(n != len(proves))
