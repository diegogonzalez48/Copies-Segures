#!/usr/bin/env python3
"""Mira les còpies de cada equip i avisa si n'hi ha cap d'estranya. No canvia res.

Ús: copies-vigila [--hores 26] [--canvi 40] [--baixada 30] [--dades /srv/copies] [--claus /etc/copies-servidor/claus]
Codi de sortida: 0 tot bé, 1 hi ha avisos, 2 no s'ha pogut mirar.
"""
import argparse
import json
import subprocess
import sys
from datetime import datetime, timedelta, timezone
from pathlib import Path

p = argparse.ArgumentParser()
p.add_argument("--hores", type=float, default=26, help="edat màxima de l'última còpia")
p.add_argument("--canvi", type=float, default=40, help="%% de fitxers nous o canviats que és sospitós")
p.add_argument("--baixada", type=float, default=30, help="%% de mida perduda que és sospitós")
p.add_argument("--dades", type=Path, default=Path("/srv/copies"))
p.add_argument("--vist", type=Path, default=Path("/etc/copies-servidor/vist.txt"), help="còpies que una persona ja ha mirat, una per línia")
p.add_argument("--claus", type=Path, default=Path("/etc/copies-servidor/claus"))
a = p.parse_args()
VIST = {li.split()[0] for li in a.vist.read_text().splitlines() if li.strip()} if a.vist.exists() else set()


def data(s):
    # restic escriu nanosegons; Python n'admet sis decimals.
    cap, _, cua = s.partition(".")
    if cua:
        zona = next((cua[i:] for i, c in enumerate(cua) if c in "Z+-"), "Z")
        s = f"{cap}.{cua[:-len(zona)][:6]}{zona}"
    return datetime.fromisoformat(s.replace("Z", "+00:00"))


def mira(equip, claus):
    r = subprocess.run(["restic", "-r", str(a.dades / equip), "--password-file", str(claus), "--no-lock", "snapshots", "--json"],
                       capture_output=True, text=True)
    if r.returncode:
        raise RuntimeError(r.stderr.strip())
    grups = {}
    for s in json.loads(r.stdout) or []:
        grups.setdefault(",".join(s.get("tags") or ["sense etiqueta"]), []).append(s)
    if not grups:
        yield "-", "no hi ha cap còpia"
    ara = datetime.now(timezone.utc)
    for grup, llista in sorted(grups.items()):
        futures = [s for s in llista if data(s["time"]) > ara + timedelta(hours=1)]
        if futures:
            yield grup, f"{len(futures)} còpies amb data del futur"
        llista = sorted((s for s in llista if s not in futures), key=lambda s: data(s["time"]))
        if not llista:
            continue
        ultima = llista[-1]
        hores = (ara - data(ultima["time"])).total_seconds() / 3600
        print(f"{equip:10} {grup:10} {len(llista):4} còpies   l'última fa {hores:5.1f} h   {ultima['short_id']}")
        if hores > a.hores:
            yield grup, f"l'última còpia té {hores:.0f} hores"
        for abans, ara_s in zip(llista, llista[1:]):
            v, n = abans.get("summary"), ara_s.get("summary")
            if not v or not n or ara_s["short_id"] in VIST:
                continue
            total = n["total_files_processed"]
            tocats = 100 * (n["files_new"] + n["files_changed"]) / total if total else 0
            # Un bolcat és un sol fitxer i sempre és nou: només se'n mira la mida.
            if total > 1 and tocats > a.canvi:
                yield grup, f"{ara_s['short_id']} ({ara_s['time'][:16]}): {tocats:.0f} % dels fitxers són nous o han canviat"
            mida_v, mida_n = v["total_bytes_processed"], n["total_bytes_processed"]
            if mida_v and 100 * (mida_v - mida_n) / mida_v > a.baixada:
                yield grup, f"{ara_s['short_id']} ({ara_s['time'][:16]}): de {mida_v} a {mida_n} bytes"


avisos = 0
claus = sorted(c for c in a.claus.iterdir() if c.is_file())
if not claus:
    sys.exit("No hi ha cap equip donat d'alta")
for c in claus:
    try:
        for grup, text in mira(c.name, c):
            print(f"AVÍS  {c.name} [{grup}] {text}")
            avisos += 1
    except (RuntimeError, OSError, ValueError) as e:
        print(f"ERROR {c.name}: {e}", file=sys.stderr)
        sys.exit(2)
sys.exit(1 if avisos else 0)
