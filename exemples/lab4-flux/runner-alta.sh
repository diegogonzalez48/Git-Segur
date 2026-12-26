#!/usr/bin/env bash
# A git01: activa les accions i dona d'alta un runner per a UN repositori. Ensenya l'UUID i el token una vegada.
# Ús: sudo ./runner-alta.sh propietari/repositori
set -euo pipefail
[ $# = 1 ] || { sed -n '2,3p' "$0"; exit 1; }
secret=$(openssl rand -hex 20)
uuid=$(sudo -u git forgejo --config /etc/forgejo/app.ini forgejo-cli actions register \
  --name runner01 --scope "$1" --secret "$secret")
# Dins de la secció [actions], i enlloc més.
sed -i '/^\[actions\]/,/^\[/ s/^ENABLED = false/ENABLED = true/' /etc/forgejo/app.ini
systemctl restart forgejo
echo "UUID=$uuid"; echo "TOKEN=$secret"
