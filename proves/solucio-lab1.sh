#!/usr/bin/env bash
# Solució del lab 1, pas a pas. Ús: ./solucio-lab1.sh carpeta
set -euo pipefail
cd "$1"
regles=$(mktemp); trap 'rm -f "$regles"' EXIT
printf '%s==>***TRET***\n' "$(cat .token)" > "$regles"
# 1. (Al món real, primer de tot: revocar el token.)
# 2. Reescriure l'historial a la còpia de la Nora.
git -C nora filter-repo --sensitive-data-removal --no-fetch --replace-text "$regles" --force
# 3. Pujar-lo.
git -C nora push --force --mirror origin
# 4. Netejar el servidor: els commits vells hi continuen fins que es purguen.
git -C servidor.git reflog expire --expire=now --all
git -C servidor.git gc -q --prune=now
# 5. En Pau llença la seva còpia i torna a clonar.
rm -rf pau; git clone -q "file://$PWD/servidor.git" pau
