#!/usr/bin/env python3
"""Fa el que fa un runner amb un pas «run»: primer substitueix les expressions ${{ }}, i després ho dona a Bash.

Ús: ./simula.py fitxer.yml "títol de la proposta"
S'executa al teu equip, sense xarxa i amb un secret inventat. Prova-hi només ordres inofensives.
"""
import re
import subprocess
import sys

import yaml  # python3-yaml

if len(sys.argv) != 3:
    sys.exit(__doc__)
fitxer, titol = sys.argv[1:]
valors = {"github.event.pull_request.title": titol, "secrets.CLAU_WEB": "inventada-0123456789"}


def substitueix(text):
    return re.sub(r"\$\{\{\s*([\w.]+)\s*\}\}", lambda m: valors.get(m[1], ""), str(text))


with open(fitxer, encoding="utf-8") as f:
    flux = yaml.safe_load(f)
for nom, job in flux["jobs"].items():
    for pas in job["steps"]:
        if "run" not in pas:
            continue
        entorn = {"PATH": "/usr/bin:/bin"}
        for origen in (flux, job, pas):
            entorn |= {k: substitueix(v) for k, v in origen.get("env", {}).items()}
        guio = substitueix(pas["run"])
        print("--- Bash rep aquest guió:", guio.rstrip(), "--- i això és el que surt:", sep="\n", flush=True)
        r = subprocess.run(["bash", "-e", "-c", guio], env=entorn)
        print(f"--- codi de sortida: {r.returncode}")
