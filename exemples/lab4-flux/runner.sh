#!/usr/bin/env bash
# Prepara runner01 (Ubuntu 26.04): Docker i forgejo-runner. Cada feina corre en un contenidor nou i sense privilegis.
# Ús: sudo ./runner.sh UUID TOKEN /camí/tls.crt     Variables: URL (https://git01.empresa.lab:3000/)
set -euo pipefail
VERSIO=13.3.0
EMPREMTA=29c95bf65db9444abdd08851c46c26fd81fc6849033d2b055cadcedb1014c5de
URL=${URL:-https://git01.empresa.lab:3000/}
[ $# = 3 ] || { sed -n '2,3p' "$0"; exit 1; }
[ "$(id -u)" = 0 ] || { echo "Cal sudo." >&2; exit 1; }
command -v docker >/dev/null || { apt-get update -q; apt-get install -y -q docker.io >/dev/null; }
if [ ! -e /usr/local/bin/forgejo-runner ] || ! echo "$EMPREMTA  /usr/local/bin/forgejo-runner" | sha256sum -c --status 2>/dev/null; then
  tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
  curl -fsSL --retry 3 -o "$tmp/r" \
    "https://code.forgejo.org/forgejo/runner/releases/download/v$VERSIO/forgejo-runner-$VERSIO-linux-amd64"
  echo "$EMPREMTA  $tmp/r" | sha256sum -c --quiet
  install -m 755 "$tmp/r" /usr/local/bin/forgejo-runner
fi
install -m 644 "$3" /usr/local/share/ca-certificates/git01.crt; update-ca-certificates >/dev/null 2>&1
id runner >/dev/null 2>&1 || useradd --system --create-home --groups docker runner
install -d -m 750 -o root -g runner /etc/forgejo-runner
install -m 640 -o root -g runner /dev/stdin /etc/forgejo-runner/config.yml <<X
log:
  level: info
runner:
  capacity: 1
  timeout: 30m
container:
  privileged: false
  valid_volumes: []
  docker_host: "-"
server:
  connections:
    git01:
      url: $URL
      uuid: $1
      token: $2
      labels:
        - "laboratori:docker://docker.io/library/debian:13"
X
cat > /etc/systemd/system/forgejo-runner.service <<'X'
[Unit]
Description=Runner de Forgejo
After=docker.service network-online.target
Requires=docker.service
[Service]
User=runner
WorkingDirectory=/home/runner
ExecStart=/usr/local/bin/forgejo-runner daemon --config /etc/forgejo-runner/config.yml
Restart=on-failure
NoNewPrivileges=yes
[Install]
WantedBy=multi-user.target
X
systemctl daemon-reload; systemctl enable -q forgejo-runner; systemctl restart forgejo-runner
