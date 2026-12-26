#!/usr/bin/env bash
# Una solució del lab 2. Ús: ./solucio-lab2.sh carpeta
set -euo pipefail
cd "$1"
# 2 i 3: fora de tot l'historial (i .env, ja que hi som)
git filter-repo --force --invert-paths --path desplega/id_ed25519 --path desplega/id_ed25519.pub --path dades/clients.sql --path .env
git remote remove origin 2>/dev/null || true
git remote add origin ssh://git@git01.empresa.lab:2222/empresa/web.git        # 4
git config --unset credential.helper                                            # 5
git config user.name "Nora Vila"; git config user.email nora@empresa.lab        # 10
sed -i 's#http://git.empresa.lab#https://git01.empresa.lab:3000#' .gitmodules   # 6
cat > desplega/desplega.sh <<'X'
#!/usr/bin/env bash
# La clau la posa l'agent SSH de qui desplega; al repositori no n'hi ha cap.
set -euo pipefail
rsync index.html web@10.10.10.21:/var/www/
X
cat > .github/workflows/web.yml <<'X'
name: Web
on:
  push:
    branches: [main]
permissions: {}
jobs:
  web:
    runs-on: ubuntu-26.04
    permissions:
      contents: read
    steps:
      - uses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7.0.1
        with:
          persist-credentials: false
      - run: grep -q '<title>' index.html
X
printf '.env\n*.sql\nid_*\n' > .gitignore
git add -A; git commit -q -m "Arregla el repositori heretat"
