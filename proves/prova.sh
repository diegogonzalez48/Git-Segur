#!/usr/bin/env bash
# Labs 1, 2 i 4 (simulador) de principi a fi. No necessita root ni toca la teva configuració de Git.
# Cal: git, git-filter-repo, gitleaks, zizmor, python3-yaml i openssh-client.   Ús: proves/prova.sh
set -euo pipefail
cd "$(dirname "$0")/.."; t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
export GIT_CONFIG_GLOBAL=$t/gitconfig GIT_CONFIG_NOSYSTEM=1; : > "$GIT_CONFIG_GLOBAL"
be=0; mal=0
ok() { local m=$1; shift; if "$@" >"$t/s" 2>&1; then echo "BÉ   $m"; be=$((be+1)); else echo "MAL  $m"; tail -5 "$t/s"; mal=$((mal+1)); fi; }
no() { ! "$@"; }
git --version; gitleaks version; zizmor --version

echo "== Lab 1"
exemples/lab1-clau/prepara.sh "$t/l1"
ok "la carpeta sembla neta"                    gitleaks dir "$t/l1/nora" --no-banner
ok "l'historial no ho és"                      no gitleaks git "$t/l1/nora" --no-banner
ok "comprova.sh diu que hi és"                 no exemples/lab1-clau/comprova.sh "$t/l1"
ok "la solució funciona"                       proves/solucio-lab1.sh "$t/l1"
ok "i no en queda cap rastre"                  exemples/lab1-clau/comprova.sh "$t/l1"

echo "== Ganxo de commit"
git init -q -b main "$t/g"; cp exemples/eines/pre-commit "$t/g/.git/hooks/"; echo "TOKEN=$(cat "$t/l1/.token")" > "$t/g/c.env"
git -C "$t/g" config user.name x; git -C "$t/g" config user.email x@empresa.lab; git -C "$t/g" add c.env
ok "atura un commit amb un token"              no git -C "$t/g" commit -m x
ok "però es pot saltar amb --no-verify"        git -C "$t/g" commit --no-verify -m x

echo "== Lab 2"
exemples/lab2-heretat/prepara.sh "$t/l2"
ok "comença amb zero de deu"                   grep -q "^0 de 10" <(exemples/lab2-heretat/comprova.sh "$t/l2" || true)
ok "la solució funciona"                       proves/solucio-lab2.sh "$t/l2"
ok "deu de deu"                                exemples/lab2-heretat/comprova.sh "$t/l2"
ok "zizmor no hi troba res"                    zizmor --offline "$t/l2/.github/workflows"

echo "== Lab 4 (simulador)"
S=exemples/lab4-flux/simula.py; T='Menú"; echo "INJECTAT: $((6*7)), i la clau fa ${#CLAU_WEB} caràcters'
ok "el vulnerable executa el títol"            grep -q "^INJECTAT: 42, i la clau fa 20" <(python3 $S exemples/lab4-flux/vulnerable.yml "$T")
ok "el segur no"                               no grep -q "INJECTAT: 42" <(python3 $S exemples/lab4-flux/segur.yml "$T")
mkdir -p "$t/z/.github/workflows"; cp exemples/lab4-flux/*.yml "$t/z/.github/workflows/"
zizmor --offline "$t/z/.github/workflows" > "$t/zz" 2>&1 || true
ok "zizmor troba la injecció, i només allà"    bash -c 'grep -A1 template-injection "$1" | grep -q vulnerable.yml && ! grep -A1 template-injection "$1" | grep -q segur.yml' _ "$t/zz"

echo "== Signatures"
ssh-keygen -q -t ed25519 -N '' -f "$t/k"; echo "nora@empresa.lab $(cat "$t/k.pub")" > "$t/signants"
git init -q -b main "$t/s1"; cd "$t/s1"; git config user.name "Nora Vila"; git config user.email nora@empresa.lab
git config gpg.format ssh; git config user.signingkey "$t/k.pub"; git config gpg.ssh.allowedSignersFile "$t/signants"
git commit -q -S --allow-empty -m "Signat"; ok "la signatura és bona" git verify-commit HEAD
git -c user.name="La direcció" -c user.email=direccio@empresa.lab commit -q --allow-empty -m "Autoritza la compra"
ok "el nom es pot falsejar, la signatura no"   no git verify-commit HEAD
echo "$be bé, $mal malament"; [ $mal = 0 ]
