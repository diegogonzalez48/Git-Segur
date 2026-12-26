#!/usr/bin/env bash
# Lab 2: quants dels deu errors queden? Només llegeix. Ús: ./comprova.sh [carpeta]
# ATENCIÓ: llegir aquest guió és llegir les solucions.
set -uo pipefail
cd "${1:-$HOME/lab2-heretat}" || exit 2
be=0
mira() { # número, text, i una ordre que ha d'anar bé si l'error ja no hi és
  local n=$1 t=$2; shift 2
  if "$@" >/dev/null 2>&1; then printf '%2s  CORREGIT  %s\n' "$n" "$t"; be=$((be+1)); else printf '%2s  PENDENT   %s\n' "$n" "$t"; fi; }
seguit()   { git ls-files | grep -qE "$1"; }
no()       { ! "$@"; }
historial(){ git log --all --format= --name-only | grep -qE "$1"; }
wf=.github/workflows/web.yml
[ -d .git ] && [ -s "$wf" ] && git rev-parse -q --verify HEAD >/dev/null ||
  { echo "Aquí no hi ha el repositori del lab, o hi falta $wf." >&2; exit 2; }

mira 1  "El fitxer .env no se segueix"                         no seguit '^\.env$'
mira 2  "La clau SSH no és enlloc de l'historial"              no historial 'id_ed25519$'
mira 3  "Les dades de clients no són enlloc de l'historial"    no historial 'clients\.sql$'
mira 4  "L'adreça del remot no porta cap token"                no grep -qE 'url = https?://[^/ ]+@' .git/config
mira 5  "Les credencials no es desen en text pla"              no grep -qE 'helper = store' .git/config
mira 6  "Cap submòdul per HTTP"                                no grep -qsE 'url = http://' .gitmodules
mira 7  "El workflow no té permís per a tot"                   no grep -qE 'write-all' $wf
mira 8  "Totes les actions van fixades per SHA"                no grep -qP 'uses:(?!.*@[0-9a-f]{40}\b)' $wf
mira 9  "Cap «curl | bash» als guions"                         no git grep -qE 'curl.*\|.*(ba)?sh' -- '*.sh'
mira 10 "Qui signa els canvis és una persona, no root"         test "$(git config --local user.email)" != root@localhost
echo "$be de 10"; [ $be = 10 ]
