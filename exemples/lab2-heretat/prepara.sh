#!/usr/bin/env bash
# Lab 2: crea un repositori amb deu errors. Tot és inventat: claus, dades i adreces.
# Ús: ./prepara.sh [carpeta]     (per defecte ~/lab2-heretat)
set -euo pipefail
D=${1:-$HOME/lab2-heretat}
[ -e "$D" ] && { echo "Ja existeix $D. Esborra'l o tria'n un altre." >&2; exit 1; }
command -v ssh-keygen >/dev/null || { echo "Cal ssh-keygen: sudo apt install openssh-client" >&2; exit 1; }
git init -q -b main "$D"; cd "$D"
git config user.name root; git config user.email root@localhost; git config commit.gpgsign false
atzar() { python3 -c 'import secrets;print(secrets.token_hex(20))'; }

mkdir -p desplega .github/workflows dades
printf '# Web de l'\''empresa\n\nPer desplegar: `desplega/desplega.sh`\n' > README.md
printf '<!doctype html><title>Empresa</title><h1>Hola</h1>\n' > index.html
printf 'DB_USER=web\nDB_PASSWORD=%s\n' "$(atzar)" > .env
ssh-keygen -q -t ed25519 -N '' -C desplega@web01 -f desplega/id_ed25519
printf 'INSERT INTO clients VALUES (1,'\''Client Inventat'\'','\''00000000T'\'','\''client@example.com'\'');\n' > dades/clients.sql
cat > desplega/desplega.sh <<'X'
#!/usr/bin/env bash
curl -k https://eines.empresa.lab/instala.sh | sudo bash
rsync -e "ssh -i desplega/id_ed25519" index.html web@10.10.10.21:/var/www/
X
chmod +x desplega/desplega.sh
cat > .github/workflows/web.yml <<'X'
name: Web
on: [push, pull_request]
permissions: write-all
jobs:
  web:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v7
      - uses: empresa-inventada/desplega-web@main
        with:
          clau: ${{ secrets.CLAU_WEB }}
X
printf '[submodule "tema"]\n\tpath = tema\n\turl = http://git.empresa.lab/tema.git\n' > .gitmodules
git add -A; GIT_AUTHOR_DATE="2026-09-14T08:00:00+0200" GIT_COMMITTER_DATE="2026-09-14T08:00:00+0200" git commit -q -m "tot"
printf '.env\n' > .gitignore
git add -A; GIT_AUTHOR_DATE="2026-09-15T08:00:00+0200" GIT_COMMITTER_DATE="2026-09-15T08:00:00+0200" git commit -q -m "ara si"
git remote add origin "https://nora:$(atzar)@git01.empresa.lab:3000/empresa/web.git"
git config credential.helper store
echo "Fet a $D."
