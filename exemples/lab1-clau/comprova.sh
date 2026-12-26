#!/usr/bin/env bash
# Lab 1: on queda encara el token? Només llegeix. Ús: ./comprova.sh [carpeta]
set -euo pipefail
D=${1:-$HOME/lab1-clau}; TOKEN=$(cat "$D/.token"); mal=0

abastable() { # commits que hi arriben des de qualsevol branca o etiqueta
  git -C "$1" log --all --format=%h -S "$TOKEN" | wc -l; }
objectes() {  # objectes que el contenen, encara que no hi apunti ningú
  git -C "$1" cat-file --batch-check='%(objectname) %(objecttype)' --batch-all-objects |
    awk '$2=="blob"{print $1}' | while read -r o; do
      if git -C "$1" cat-file blob "$o" | grep -qaF "$TOKEN"; then echo "$o"; fi; done | wc -l; }

printf '%-14s %-22s %s\n' "Repositori" "Commits que el citen" "Objectes que el contenen"
for r in nora servidor.git pau; do
  a=$(abastable "$D/$r"); o=$(objectes "$D/$r"); printf '%-14s %-22s %s\n' "$r" "$a" "$o"
  [ "$a$o" = 00 ] || mal=1
done
[ $mal = 0 ] && echo "NET: no en queda cap rastre en aquests tres repositoris." || echo "ENCARA HI ÉS."
exit $mal
