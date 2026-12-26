#!/usr/bin/env bash
# Còpia de Forgejo: base de dades, repositoris, configuració i claus, tot del mateix instant.
# Atura el servei uns segons. Ús: sudo forgejo-copia [carpeta]
set -euo pipefail
desti=${1:-/var/backups/forgejo}
[ "$(id -u)" = 0 ] || { echo "Cal sudo." >&2; exit 1; }
install -d -m 700 "$desti"
fitxer="$desti/forgejo-$(date +%Y%m%d-%H%M%S).tar.zst"
systemctl stop forgejo
trap 'systemctl start forgejo' EXIT
( umask 077; tar -C / --zstd -cf "$fitxer" var/lib/forgejo etc/forgejo )
( cd "$desti" && sha256sum "$(basename "$fitxer")" > "$fitxer.sha256" )
echo "$fitxer"
echo "Porta els secrets del servidor: guarda-la xifrada i en un altre equip." >&2
