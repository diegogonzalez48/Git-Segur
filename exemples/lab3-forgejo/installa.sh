#!/usr/bin/env bash
# Instal·la Forgejo a git01 (Ubuntu 26.04). Es pot tornar a executar: no toca una configuració que ja hi sigui.
# Ús: sudo ./installa.sh          Variables: NOM (git01.empresa.lab) i IP (10.10.10.70)
set -euo pipefail
VERSIO=15.0.15
EMPREMTA=aa6bd5f5705836f849205bf9784a57e6beb44320b6ba3f0cb7c6174ca7d64921
NOM=${NOM:-git01.empresa.lab}; IP=${IP:-10.10.10.70}
aqui=$(cd "$(dirname "$0")" && pwd)
[ "$(id -u)" = 0 ] || { echo "Cal sudo." >&2; exit 1; }
[ "$(uname -m)" = x86_64 ] || { echo "Aquest guió només porta l'empremta per a x86_64." >&2; exit 1; }

apt-get update -q; apt-get install -y -q git git-lfs openssl curl zstd sqlite3 >/dev/null

# El binari, comprovat amb l'empremta fixada.
if [ ! -e /usr/local/bin/forgejo ] || ! echo "$EMPREMTA  /usr/local/bin/forgejo" | sha256sum -c --status 2>/dev/null; then
  tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
  curl -fsSL --retry 3 -o "$tmp/forgejo" \
    "https://code.forgejo.org/forgejo/forgejo/releases/download/v$VERSIO/forgejo-$VERSIO-linux-amd64"
  echo "$EMPREMTA  $tmp/forgejo" | sha256sum -c --quiet
  install -m 755 "$tmp/forgejo" /usr/local/bin/forgejo
fi

id git >/dev/null 2>&1 || adduser --system --group --shell /bin/bash --home /home/git --disabled-password git >/dev/null
install -d -o git -g git -m 750 /var/lib/forgejo
install -d -o root -g git -m 750 /etc/forgejo

if [ ! -e /etc/forgejo/tls.key ]; then   # certificat propi del laboratori; a l'empresa, el de la vostra CA
  openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 -nodes -days 365 -subj "/CN=$NOM" \
    -addext "subjectAltName=DNS:$NOM,IP:$IP" -keyout /etc/forgejo/tls.key -out /etc/forgejo/tls.crt 2>/dev/null
  chown root:git /etc/forgejo/tls.key; chmod 640 /etc/forgejo/tls.key; chmod 644 /etc/forgejo/tls.crt
fi
if [ ! -e /etc/forgejo/app.ini ]; then
  secret() { sudo -u git forgejo generate secret "$1"; }
  sed -e "s|@NOM@|$NOM|" -e "s|@SECRET_KEY@|$(secret SECRET_KEY)|" \
      -e "s|@INTERNAL_TOKEN@|$(secret INTERNAL_TOKEN)|" -e "s|@JWT_SECRET@|$(secret JWT_SECRET)|" \
      "$aqui/app.ini" | install -o root -g git -m 640 /dev/stdin /etc/forgejo/app.ini
fi
install -m 644 "$aqui/forgejo.service" /etc/systemd/system/forgejo.service
install -m 755 "$aqui/copia.sh" /usr/local/sbin/forgejo-copia
systemctl daemon-reload; systemctl enable -q forgejo; systemctl restart forgejo
for _ in $(seq 30); do
  curl -fsS --cacert /etc/forgejo/tls.crt --resolve "$NOM:3000:127.0.0.1" "https://$NOM:3000/api/healthz" >/dev/null 2>&1 && break; sleep 1; done
curl -fsS --cacert /etc/forgejo/tls.crt --resolve "$NOM:3000:127.0.0.1" "https://$NOM:3000/api/healthz" >/dev/null
echo "Forgejo $VERSIO en marxa a https://$NOM:3000/"
