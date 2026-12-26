#!/usr/bin/env bash
# Crea un compte. La contrasenya surt una sola vegada i s'ha de canviar en entrar.
# Ús: sudo ./usuari.sh nom correu [--admin]
set -euo pipefail
[ $# -ge 2 ] || { sed -n '2,3p' "$0"; exit 1; }
sudo -u git forgejo --config /etc/forgejo/app.ini admin user create \
  --username "$1" --email "$2" --random-password --random-password-length 20 --must-change-password=true "${@:3}"
