#!/usr/bin/env bash
# Labs 3 i 4 de principi a fi en una màquina d'un sol ús (Ubuntu 26.04): instal·la, comprova, restaura i injecta.
# Ús: sudo proves/prova-forgejo.sh --sí
set -euo pipefail
[ "${1:-}" = --sí ] && [ "$(id -u)" = 0 ] || { echo "Només en una màquina d'un sol ús: sudo $0 --sí" >&2; exit 1; }
cd "$(dirname "$0")/.."; L3=exemples/lab3-forgejo; L4=exemples/lab4-flux
export NOM=git01.empresa.lab IP=127.0.0.1 GIT_CONFIG_GLOBAL; GIT_CONFIG_GLOBAL=$(mktemp)
grep -q "$NOM" /etc/hosts || echo "127.0.0.1 $NOM" >> /etc/hosts
W=https://$NOM:3000; t=$(mktemp -d); be=0; mal=0
ok() { local m=$1; shift; if "$@"; then echo "BÉ   $m"; be=$((be+1)); else echo "MAL  $m"; mal=$((mal+1)); fi; }
codi() { curl -s -o /dev/null -w '%{http_code}' --cacert /etc/forgejo/tls.crt "$@"; }
api() { local m=$1 p=$2 tk=$3; shift 3; curl -s --cacert /etc/forgejo/tls.crt -X "$m" -H "Authorization: token $tk" -H 'Content-Type: application/json' "$W/api/v1$p" "$@"; }
token() { sudo -u git forgejo --config /etc/forgejo/app.ini admin user generate-access-token --username "$1" --token-name prova --scopes "$2" --raw; }

$L3/installa.sh
ok "respon i és la versió esperada" grep -q "15.0.15" <(forgejo --version)
$L3/usuari.sh gitadmin gitadmin@empresa.lab --admin > "$t/admin"
$L3/usuari.sh nora nora@empresa.lab > "$t/nora"; $L3/usuari.sh pau pau@empresa.lab > "$t/pau"
pw() { sed -n "s/.*password is '\(.*\)'.*/\1/p" "$t/$1"; }
ok "la contrasenya surt una vegada"           grep -qi password "$t/admin"
ok "sense entrar no es veu cap projecte (303/403)" grep -qE '^(303|403)$' <(codi "$W/explore/repos"; echo)
ok "l'API anònima no respon dades (401/403)"  grep -qE '^(401|403)$' <(codi "$W/api/v1/repos/search"; echo)
curl -s --cacert /etc/forgejo/tls.crt "$W/user/sign_up" > "$t/alta"
ok "el registre és tancat"                    bash -c '! grep -q "name=\"retype\"" "$1"' _ "$t/alta"
ok "app.ini no el pot llegir tothom"          test "$(stat -c %a /etc/forgejo/app.ini)" = 640
echo "systemd-analyze: $(systemd-analyze security forgejo --no-pager 2>/dev/null | tail -1)"

# El compte acabat de crear ha de canviar la contrasenya; a la prova ho fa l'administració.
for u in gitadmin nora pau; do sudo -u git forgejo --config /etc/forgejo/app.ini admin user must-change-password --unset "$u" >/dev/null 2>&1 || true; done

TN=$(token nora write:repository,write:user,write:issue); TP=$(token pau write:repository,write:user,write:issue)
api POST /user/repos "$TN" -d '{"name":"web","auto_init":true}' > "$t/r"
ok "un repositori nou és privat"              test "$(jq .private "$t/r")" = true
ok "en Pau no el veu (404)"                   test "$(codi -H "Authorization: token $TP" "$W/api/v1/repos/nora/web")" = 404
api PUT /repos/nora/web/collaborators/pau "$TN" -d '{"permission":"write"}'

# SSH i signatures
for u in nora pau; do ssh-keygen -q -t ed25519 -N '' -C "$u" -f "$t/$u.key"; done
clau() { echo "{\"title\":\"portàtil\",\"key\":\"$(cat "$t/$1.key.pub")\"}"; }
ok "amb un token no es pot afegir una clau (401)" test "$(codi -H "Authorization: token $TN" -H 'Content-Type: application/json' -d "$(clau nora)" "$W/api/v1/user/keys")" = 401
for u in nora pau; do
  ok "clau SSH de $u, amb la contrasenya"     test "$(codi -u "$u:$(pw $u)" -H 'Content-Type: application/json' -d "$(clau $u)" "$W/api/v1/user/keys")" = 201; done
ssh-keyscan -p 2222 "$NOM" > "$t/kh" 2>/dev/null
s() { echo "ssh -i $t/$1.key -o IdentitiesOnly=yes -o UserKnownHostsFile=$t/kh"; }
GIT_SSH_COMMAND=$(s nora) git clone -q "ssh://git@$NOM:2222/nora/web.git" "$t/web"; cd "$t/web"
git config user.name "Nora Vila"; git config user.email nora@empresa.lab
api POST /repos/nora/web/branch_protections "$TN" -d '{"rule_name":"main","enable_push":false,"required_approvals":1}' >/dev/null
echo hola > a; git add a; git commit -q -m "Directe a main"
GIT_SSH_COMMAND=$(s nora) git push origin main > "$t/push" 2>&1 && r=1 || r=0
grep -iE "remote:|rejected" "$t/push" | head -4 || true
ok "ningú puja directament a main"            test $r = 0
ok "l'SSH no dona cap terminal"               bash -c '! $1 -p 2222 git@'"$NOM"' id 2>&1 | grep -q uid=' _ "$(s nora)"
git switch -q -c canvi; GIT_SSH_COMMAND=$(s nora) git push -q origin canvi
api POST /repos/nora/web/pulls "$TN" -d '{"head":"canvi","base":"main","title":"Un canvi"}' > "$t/pr"; n=$(jq .number "$t/pr")
api POST "/repos/nora/web/pulls/$n/merge" "$TN" -d '{"Do":"merge"}' > "$t/m1"
ok "sense revisió no es fusiona"              grep -qiE "approv|not allowed|merge" "$t/m1"
api POST "/repos/nora/web/pulls/$n/reviews" "$TP" -d '{"event":"APPROVED","body":"Vist"}' >/dev/null
sleep 2; ok "amb l'aprovació d'en Pau, sí"    test "$(codi -X POST -H "Authorization: token $TN" -H 'Content-Type: application/json' -d '{"Do":"merge"}' "$W/api/v1/repos/nora/web/pulls/$n/merge")" = 200
cd - >/dev/null

# Còpia, desastre i restauració
abans=$(api GET /repos/nora/web/branches/main "$TN" | jq -r .commit.id)
f=$(forgejo-copia "$t/copies" 2>/dev/null)
ok "la còpia només la llegeix root"           test "$(stat -c %a "$f")" = 600
systemctl stop forgejo; rm -rf /var/lib/forgejo /etc/forgejo /home/git/.ssh
s0=$(date +%s); $L3/installa.sh >/dev/null; $L3/restaura.sh "$f" --substitueix; echo "restaurat en $(( $(date +%s)-s0 )) s"
for _ in $(seq 20); do [ "$(codi "$W/api/healthz")" = 200 ] && break; sleep 1; done
ok "mateix commit després de restaurar"       test "$(api GET /repos/nora/web/branches/main "$TN" | jq -r .commit.id)" = "$abans"
ok "les claus SSH i la del servidor hi són"   env GIT_SSH_COMMAND="$(s nora) -o StrictHostKeyChecking=yes" git ls-remote -q "ssh://git@$NOM:2222/nora/web.git"
echo "memòria de Forgejo: $(( $(systemctl show -p MemoryCurrent --value forgejo)/1048576 )) MB (cgroup), $(ps -o rss= -C forgejo | awk '{s+=$1}END{print int(s/1024)}') MB (RSS)"

# Lab 4: el flux vulnerable i el segur, en un runner de debò
$L4/runner-alta.sh nora/web > "$t/runner"; . "$t/runner"
for _ in $(seq 20); do [ "$(codi "$W/api/healthz")" = 200 ] && break; sleep 1; done
URL=$W/ $L4/runner.sh "$UUID" "$TOKEN" /etc/forgejo/tls.crt
api PATCH /repos/nora/web "$TN" -d '{"has_actions":true}' >/dev/null
api PUT /repos/nora/web/actions/secrets/CLAU_WEB "$TN" -d '{"data":"inventada-0123456789"}'
api DELETE /repos/nora/web/branch_protections/main "$TN"
prova() { # fitxer, branca, títol: deixa el registre de l'execució a $t/log
  local abans; abans=$(find /var/lib/forgejo -name '*.log*' -path '*actions_log*' | wc -l)
  ( cd "$t/web"; git switch -q main; GIT_SSH_COMMAND=$(s nora) git pull -q --no-rebase origin main; git switch -q -c "$2"
    mkdir -p .forgejo/workflows; rm -f .forgejo/workflows/*; cp "$OLDPWD/$L4/$1" .forgejo/workflows/; git add -A; git commit -q -m "$2"
    GIT_SSH_COMMAND=$(s nora) git push -q origin "$2" )
  jq -n --arg h "$2" --arg t "$3" '{head:$h,base:"main",title:$t}' | api POST /repos/nora/web/pulls "$TN" -d @- >/dev/null
  for _ in $(seq 60); do
    [ "$(api GET '/repos/nora/web/actions/tasks?limit=1' "$TN" | jq -r '.workflow_runs[0]|select(.head_branch!=null)|.status')" = success ] &&
    [ "$(find /var/lib/forgejo -name '*.log*' -path '*actions_log*' | wc -l)" -gt "$abans" ] && break; sleep 3; done; sleep 4
  x=$(find /var/lib/forgejo -path '*actions_log*' -name '*.log*' -printf '%T@ %p\n' | sort -n | tail -1 | cut -d' ' -f2)
  case $x in *.zst) zstd -dc "$x";; *) cat "$x";; esac > "$t/log"; }
T='Menú"; echo "INJECTAT: $((6*7)), i la clau fa ${#CLAU_WEB} caràcters'
prova vulnerable.yml vulnerable "$T"; grep -E "Revisant|INJECTAT" "$t/log" || tail -20 "$t/log"
ok "el flux vulnerable executa el títol"      grep -q "INJECTAT: 42, i la clau fa 20" "$t/log"
prova segur.yml segur "$T"; grep -E "Revisant" "$t/log" || tail -20 "$t/log"
ok "el flux segur només l'escriu"             bash -c 'grep -q "Revisant: Menú\"" "$1" && ! grep -q "INJECTAT: 42" "$1"' _ "$t/log"
echo "$be bé, $mal malament"; [ $mal = 0 ]
