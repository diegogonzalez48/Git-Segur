#!/usr/bin/env bash
# Lab 1: crea un «servidor», el repositori de la Nora i el d'en Pau, amb un token filtrat.
# El token s'inventa cada vegada: té el format d'un de GitHub i no obre res.
# Ús: ./prepara.sh [carpeta]     (per defecte ~/lab1-clau)
set -euo pipefail
D=${1:-$HOME/lab1-clau}
[ -e "$D" ] && { echo "Ja existeix $D. Esborra'l o tria'n un altre." >&2; exit 1; }
mkdir -p "$D"; cd "$D"; D=$PWD
atzar() { python3 -c 'import secrets,string;print("".join(secrets.choice(string.ascii_letters+string.digits) for _ in range(36)))'; }
TOKEN="gh""p_$(atzar)"

git init -q --bare -b main servidor.git
git clone -q "file://$PWD/servidor.git" nora 2>/dev/null
cd nora
git config user.name "Nora Vila"; git config user.email nora@empresa.lab; git config commit.gpgsign false
desa() { git add -A; GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -q -m "$2"; }

printf '# Inventari\n\nGuió que envia l'\''inventari a la intranet.\n' > README.md
desa "2026-11-02T09:00:00+0100" "Primera versió"
printf '#!/usr/bin/env bash\nset -euo pipefail\nsource ./config.env\nlscpu | head -3\n' > inventari.sh; chmod +x inventari.sh
printf 'URL=https://intranet.empresa.lab\nTOKEN=%s\n' "$TOKEN" > config.env
desa "2026-11-02T10:30:00+0100" "Afegeix el guió d'inventari"
printf '\n## Ús\n\n    ./inventari.sh\n' >> README.md
desa "2026-11-03T11:00:00+0100" "Documenta com s'executa"
git switch -q -c proves
printf 'curl -H "Authorization: Bearer %s" "$URL"\n' "$TOKEN" > prova-enviament.sh
desa "2026-11-04T12:00:00+0100" "Prova d'enviament"
git switch -q main
git tag v1.0
git rm -q --cached config.env; rm config.env; echo config.env > .gitignore
printf 'URL=https://intranet.empresa.lab\nTOKEN=\n' > config.env.exemple
desa "2026-11-05T09:15:00+0100" "Treu la contrasenya, que no hi hauria de ser"
git push -q origin main proves v1.0
cd ..
git clone -q "file://$PWD/servidor.git" pau
git -C pau config user.name "Pau Serra"; git -C pau config user.email pau@empresa.lab; git -C pau config commit.gpgsign false
printf '%s\n' "$TOKEN" > .token; chmod 600 .token
echo "Fet a $D: servidor.git, nora/ i pau/. Comença per nora/."
